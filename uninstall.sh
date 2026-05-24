#!/bin/bash
set -e

XKB_DIR="${HOME}/.config/xkb"

rm -f "${XKB_DIR}/symbols/khm"
rm -f "${XKB_DIR}/rules/evdev.lst"
rm -f "${XKB_DIR}/rules/evdev.xml"

# Remove empty dirs if they exist
rmdir "${XKB_DIR}/symbols" 2>/dev/null || true
rmdir "${XKB_DIR}/rules" 2>/dev/null || true
rmdir "${XKB_DIR}" 2>/dev/null || true

echo "Uninstalled Khmer Agentos Mac Keyboard from ${XKB_DIR}"
