#!/bin/sh
# Screen Recording 0.6.5 - Designed by Mardo22 - installer for Dreambox Two (DreamOS, aarch64).
# Copy this script together with the .deb and SHA256SUMS.txt from releases/0.6.5/ into one folder
# on the receiver, then run as root (telnet / SSH):
#   sh install.sh           installs the package next to the script (nothing is downloaded)
#   sh install.sh --check    only checks the SHA-256, installs nothing
set -e
PKG="enigma2-plugin-extensions-screenrecording"
VER="0.6.5"
DEB="${PKG}_${VER}_arm64.deb"
DIR=$(cd "$(dirname "$0")" && pwd)
say() { echo "Screen Recording: $*"; }

[ -f "$DIR/$DEB" ] || { say "package $DEB not found next to this script."; exit 1; }

if [ -f "$DIR/SHA256SUMS.txt" ] && command -v sha256sum >/dev/null 2>&1; then
    ( cd "$DIR" && sha256sum -c SHA256SUMS.txt ) || { say "SHA-256 check FAILED - not installing."; exit 1; }
    say "SHA-256 OK."
fi
[ "$1" = "--check" ] && { say "check only - nothing installed."; exit 0; }

say "installing $DEB ..."
dpkg -i "$DIR/$DEB"
say "done. Restart the GUI:  systemctl restart enigma2"
