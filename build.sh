#!/bin/bash
# Builds the launcher Flatpak with no SDK or flatpak-builder needed.
# Usage: ./build.sh            -> builds and installs for this user
#        ./build.sh --bundle   -> also writes claude-code-launcher.flatpak to share
set -euo pipefail
cd "$(dirname "$0")"
APP=com.citelao.ClaudeLauncher
RUNTIME=org.freedesktop.Platform
BRANCH=25.08
rm -rf build repo
flatpak build-init build $APP $RUNTIME $RUNTIME $BRANCH
install -Dm755 launcher.sh build/files/bin/claude-code-launcher
install -Dm644 session.sh build/files/share/claude-code-launcher/session.sh
install -Dm644 $APP.desktop build/files/share/applications/$APP.desktop
install -Dm644 icon.svg build/files/share/icons/hicolor/scalable/apps/$APP.svg
if command -v rsvg-convert >/dev/null; then
  for s in 64 128 256 512; do
    mkdir -p build/files/share/icons/hicolor/${s}x${s}/apps
    rsvg-convert -w $s -h $s icon.svg -o build/files/share/icons/hicolor/${s}x${s}/apps/$APP.png
  done
fi
flatpak build-finish build --command=claude-code-launcher --talk-name=org.freedesktop.Flatpak
flatpak build-export repo build
flatpak --user remote-add --if-not-exists --no-gpg-verify claude-launcher-local "$PWD/repo"
flatpak --user install -y --reinstall claude-launcher-local $APP
if [ "${1:-}" = "--bundle" ]; then
  flatpak build-bundle --runtime-repo=https://flathub.org/repo/flathub.flatpakrepo repo claude-code-launcher.flatpak $APP
  echo "Wrote $PWD/claude-code-launcher.flatpak"
fi
