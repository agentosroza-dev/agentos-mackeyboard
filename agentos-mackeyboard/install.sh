#!/bin/bash
set -e

XKB_DIR="${HOME}/.config/xkb"

mkdir -p "${XKB_DIR}/symbols"
mkdir -p "${XKB_DIR}/rules"

cp khm "${XKB_DIR}/symbols/"
cp evdev.lst evdev.xml "${XKB_DIR}/rules/"

echo "Installed to ${XKB_DIR}"
echo ""
echo "To activate, run:"
echo "  setxkbmap -I${XKB_DIR} khm -print | xkbcomp -I${XKB_DIR} - \$DISPLAY"
echo ""
echo "Or add this to ~/.profile or ~/.xprofile for persistence:"
echo "  export XKB_CONFIG_ROOT=\${XKB_CONFIG_ROOT:-\$HOME/.config/xkb}"
