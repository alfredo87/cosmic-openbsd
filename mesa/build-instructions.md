# Mesa 25.0.7 with Wayland EGL on OpenBSD

Use the verified Xenocara source archive from OpenBSD 8.0.

The Mesa installation must remain separate from system Mesa.

Required tools include Meson, Ninja, Python, Mako, PyYAML,
Bison, Flex, Wayland, Wayland protocols, libdrm and LLVM.

Configure from the Xenocara lib/mesa directory:

```sh
export PKG_CONFIG_PATH=/usr/X11R6/lib/pkgconfig:/usr/local/lib/pkgconfig:/usr/local/share/pkgconfig

meson setup build-wayland \
    --prefix="$HOME/cosmic-dev/mesa-install" \
    --libdir=lib \
    --buildtype=release \
    -Dcpp_rtti=false \
    -Dplatforms=wayland \
    -Dgallium-drivers=radeonsi,llvmpipe \
    '-Dvulkan-drivers=[]' \
    -Degl=enabled \
    -Dgbm=enabled \
    -Dglx=disabled \
    -Dgles1=disabled \
    -Dgles2=enabled \
    -Dllvm=enabled \
    -Dshared-llvm=enabled \
    -Dgallium-va=disabled \
    -Dgallium-vdpau=disabled \
    -Dglvnd=disabled

ninja -C build-wayland -j 4

meson install -C build-wayland --no-rebuild
```

Both EGL Wayland platform extensions were verified.
No modifications to Mesa source code were required.
Do not install over /usr/X11R6/lib.
