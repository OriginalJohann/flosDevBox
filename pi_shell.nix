# pi_shell.nix
# Nix shell exposing the shared libraries required by the Playwright
# browsers in ~/.cache/ms-playwright (installed via `npx playwright install`).
#
# NixOS refuses to run foreign dynamic binaries (stub-ld) unless the loader
# can resolve every library, so all required .so files must be reachable
# via LD_LIBRARY_PATH. Current nixpkgs no longer sets LD_LIBRARY_PATH for
# mkShell automatically, so we build it explicitly from the same package
# list and export it as a shell variable.
#
# Note: the Playwright ELFs were already patched once (patchelf) to point
# their interpreter at ${pkgs.glibc}/lib/ld-linux-x86-64.so.2 instead of
# the stubbed /lib64/ld-linux-x86-64.so.2. New `npx playwright install`
# downloads would need the same one-off patch.
{ pkgs ? import <nixpkgs> { } }:

let
  libPkgs = with pkgs; [
    # glib-2.0 / gobject-2.0 / gio-2.0 (libs live in the 'out' output)
    glib.out
    # nss3 / nssutil3 / smime3
    nss
    # nspr4
    nspr
    # atk-1.0 / atk-bridge-2.0 and atspi
    atk
    at-spi2-core
    # X11 core + extensions
    libx11
    libxext
    libxcomposite
    libxdamage
    libxfixes
    libxrandr
    libxcb
    libxkbcommon
    # gbm (GPU buffer management)
    mesa
    libgbm
    # cairo + pango (pulls in harfbuzz, freetype, fontconfig)
    # pango.out: runtime .so libs; plain 'pango' is the bin output (no libs!)
    cairo
    pango.out
    # cups / dbus / expat / alsa / udev
    cups.lib
    dbus.lib
    expat
    alsa-lib
    systemd
    php83
    php83Packages.composer
    nodejs_latest
    stdenv.cc.cc.lib
    python3
    python3Packages.pip
    python3Packages.virtualenv
    python3Packages.pymysql
    git
    gh
    bash
    nodejs_latest
    tmux
  ];
in
pkgs.mkShell {
  packages = libPkgs;
  LD_LIBRARY_PATH =
    builtins.concatStringsSep ":"
    (builtins.map (p: "${p}/lib") libPkgs);

      shellHook = ''
    echo "Entwicklungsumgebung geladen!"

    # Load local (gitignored) env file, e.g. GH_TOKEN; see .env.example.
    # 'set -a' exports every variable so child processes like gh see it.
    if [ -f .env ]; then
      set -a
      . ./.env
      set +a
    fi

    pi
  '';
}
