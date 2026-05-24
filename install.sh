#!/bin/bash
set -e

BASE_URL="https://raw.githubusercontent.com/agentosroza-dev/agentos-mackeyboard/main"
XKB_DIR="${HOME}/.config/xkb"

mkdir -p "${XKB_DIR}/symbols"
mkdir -p "${XKB_DIR}/rules"

echo "Downloading keyboard files..."
for f in khm evdev.lst evdev.xml; do
  curl -sSL "${BASE_URL}/${f}" -o "/tmp/${f}"
done

cp /tmp/khm "${XKB_DIR}/symbols/"
cp /tmp/evdev.lst /tmp/evdev.xml "${XKB_DIR}/rules/"

echo "Installed to ${XKB_DIR}"
echo ""
echo "To activate, run:"
echo "  setxkbmap -I${XKB_DIR} khm -print | xkbcomp -I${XKB_DIR} - \$DISPLAY"
echo ""
echo "Or add this to ~/.profile or ~/.xprofile for persistence:"
echo "  export XKB_CONFIG_ROOT=\${XKB_CONFIG_ROOT:-\$HOME/.config/xkb}"
