/* SPDX-License-Identifier: GPL-3.0-only */

#include <sys/types.h>
#include <sys/resource.h>
#include <sys/stat.h>
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <string.h>
#include <unistd.h>

#define PASSWORD_MAX 1022

/*
 * Read one password from a private pipe.
 * EOF terminates the password.
 * Reject empty, oversized or embedded-NUL input.
 */
static int
read_password(char *password, size_t capacity)
{
    size_t used = 0;
    unsigned char byte = 0;
    ssize_t n;

    for (;;) {
        n = read(STDIN_FILENO, &byte, 1);

        if (n == -1 && errno == EINTR)
            continue;

        if (n == -1)
            goto fail;

        if (n == 0)
            break;

        if (byte == 0 || used >= capacity - 1)
            goto fail;

        password[used++] = (char)byte;
    }

    if (used == 0)
        goto fail;

    password[used] = '\0';
    explicit_bzero(&byte, sizeof(byte));
    return 0;

fail:
    explicit_bzero(&byte, sizeof(byte));
    explicit_bzero(password, capacity);
    return -1;
}

#include <pwd.h>
#include <grp.h>
#include <stdlib.h>
#include <login_cap.h>
#include <bsd_auth.h>

#define AUTH_REJECT_FLAGS \
    (AUTH_SILENT | AUTH_CHALLENGE | AUTH_EXPIRED | AUTH_PWEXPIRED)

static int
authentication_ok(int state)
{
    return (state & AUTH_OKAY) != 0 &&
        (state & AUTH_REJECT_FLAGS) == 0;
}

int
main(int argc, char **argv)
{
    char password[PASSWORD_MAX + 1] = {0};
    struct passwd *pw;
    struct group *auth_group;
    auth_session_t *session = NULL;
    int result = EXIT_FAILURE;
    int state;
    struct stat st;
    struct rlimit core_limit = {0, 0};

    (void)argv;

    if (argc != 1)
        goto done;

    if (getuid() != 1000 || geteuid() != getuid())
        goto done;

    if (setrlimit(RLIMIT_CORE, &core_limit) == -1)
        goto done;

    if (fcntl(STDIN_FILENO, F_GETFD) == -1 ||
        fcntl(STDOUT_FILENO, F_GETFD) == -1 ||
        fcntl(STDERR_FILENO, F_GETFD) == -1)
        goto done;

    closefrom(3);

    int nullfd = open("/dev/null", O_WRONLY);
    if (nullfd == -1)
        goto done;

    if (dup2(nullfd, STDOUT_FILENO) == -1) {
        close(nullfd);
        goto done;
    }

    if (nullfd != STDOUT_FILENO)
        close(nullfd);

    if (fstat(STDIN_FILENO, &st) == -1 ||
        !S_ISFIFO(st.st_mode))
        goto done;

    static char *empty_env[] = { NULL };
    extern char **environ;

    environ = empty_env;

    if (setenv("PATH", "/usr/bin:/bin", 1) == -1)
        goto done;

    if (pledge("stdio rpath wpath getpw proc exec", NULL) == -1)
        goto done;

    auth_group = getgrnam("auth");
    if (auth_group == NULL ||
        getegid() != auth_group->gr_gid)
        goto done;

    pw = getpwuid(getuid());
    if (pw == NULL)
        goto done;

    if (signal(SIGALRM, SIG_DFL) == SIG_ERR)
        goto done;

    sigset_t signals;

    if (sigemptyset(&signals) == -1 ||
        sigaddset(&signals, SIGALRM) == -1 ||
        sigprocmask(SIG_UNBLOCK, &signals, NULL) == -1)
        goto done;

    alarm(10);

    if (read_password(password, sizeof(password)) != 0)
        goto done;

    alarm(30);

    session = auth_usercheck(pw->pw_name, NULL,
        "auth-lock", password);

    explicit_bzero(password, sizeof(password));

    if (session == NULL)
        goto done;

    state = auth_getstate(session);

    if (!authentication_ok(state))
        goto done;

    if (auth_check_change(session) < 0)
        goto done;

    if (!authentication_ok(auth_getstate(session)))
        goto done;

    if (!auth_approval(session, NULL, NULL, "lock"))
        goto done;

    if (!authentication_ok(auth_getstate(session)))
        goto done;

    result = EXIT_SUCCESS;

done:
    explicit_bzero(password, sizeof(password));

    if (session != NULL) {
        if (result != EXIT_SUCCESS)
            auth_setstate(session, 0);

        auth_clrenv(session);

        state = auth_close(session);

        if (!authentication_ok(state))
            result = EXIT_FAILURE;
    }

    alarm(0);

    return result;
}
