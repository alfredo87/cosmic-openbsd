# Native COSMIC keyboard shortcuts and logout

## 27 December 2026

Tested on GEEKOM A8 running OpenBSD 8.0 amd64.

### Keyboard shortcuts

Installed upstream configuration files at:

/usr/local/share/cosmic/com.system76.CosmicSettings.Shortcuts/v1/

- defaults: from cosmic-comp/data/keybindings.ron
- system_actions: from cosmic-settings-daemon/data/system_actions.ron

Terminal launching, window maximisation and Alt+F4 verified.
Workspace number shortcuts require further investigation.

### Native session logout

- Private session-specific Unix socket.
- Power applet supports native COSMIC and Sway sessions.
- Power-menu confirmation and cancellation retained.
- Super+Shift+Escape invokes the native logout helper.
- Keyboard logout is immediate, without confirmation.
- Successful return to the OpenBSD console.
- No remaining compositor, panel, wallpaper or notification processes.
- Logout socket removed after session termination.

### Installation

Install cosmic-openbsd-logout into ~/.local/bin with mode 755.
Use the updated native startup scripts.
Install the local shortcuts-system_actions and shortcuts-custom
configuration under the native session's XDG_CONFIG_HOME, in
cosmic/com.system76.CosmicSettings.Shortcuts/v1/,
as system_actions and custom respectively.

Preserve and merge existing user shortcut preferences.

### Remaining issues

Previous startup logs are retained for diagnosing intermittent
startup failures. The startup failure itself is not yet resolved.
Linux-specific system actions require further adaptation.

Upstream cosmic-settings-daemon revision: e37160f14d1e7ee428f973cd2848b4e95f83dfe1
