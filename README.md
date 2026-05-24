# Khmer Agentos Mac Keyboard

Khmer Unicode keyboard layout for Linux (X11/XOrg). Designed by the National Information Communications Technology Development Authority Agentos.

Version **3.0.0** — 10.09.2022

## Quick Install (no sudo)

```bash
curl -sSL https://raw.githubusercontent.com/agentosroza-dev/agentos-mackeyboard/main/install.sh | bash
```

### Activate

```bash
setxkbmap -I$HOME/.config/xkb khm -print | xkbcomp -I$HOME/.config/xkb - $DISPLAY
```

For persistence, add to `~/.profile` or `~/.xprofile`:

```bash
export XKB_CONFIG_ROOT=${XKB_CONFIG_ROOT:-$HOME/.config/xkb}
```

## Uninstall (no sudo)

```bash
curl -sSL https://raw.githubusercontent.com/agentosroza-dev/agentos-mackeyboard/main/uninstall.sh | bash
```

## Manual Install (system-wide, needs sudo)

```bash
sudo cp khm /usr/share/X11/xkb/symbols/
sudo cp evdev.lst evdev.xml /usr/share/X11/xkb/rules/
```

Then select **Khmer Agentos Mac Keyboard** from your system's keyboard settings.

## Layout

The layout maps Khmer Unicode characters across **4 levels** per key:

| Level | Modifier | Description |
|-------|----------|-------------|
| 1 | (none) | Base Khmer character |
| 2 | Shift | Shifted Khmer character |
| 3 | Right Alt | Special characters / Unicode control |
| 4 | Right Alt + Shift | Extended symbols |

### Row mappings

`` `1234567890-= `` — Khmer digits, punctuation, Unicode joiners

**q w e r t y u i o p [ ]** — Consonants and sub-consonants

**a s d f g h j k l ; '** — Vowels and dependent signs

**z x c v b n m , . /** — More consonants and punctuation

### Special keys

- **Right Alt** — 3rd level access (configured via `level3(ralt_switch)`)
- **Space + Shift** — Zero-width space (0x200b)
- **Space + Alt** — No-break space (0x00a0)

## Variants

| Variant | Description |
|---------|-------------|
| `basic` | Default Khmer Agentos layout |
| `olpc` | OLPC-optimized variant with reordered modifier keys |

## Files

| File | Purpose |
|------|---------|
| `khm` | XKB symbols file — keyboard key mappings |
| `evdev.lst` | Layout registry for the XKB rules system |
| `evdev.xml` | XML metadata for GNOME/KDE settings UIs |
| `install.sh` | User-local install script (no sudo) |

## Requirements

- Linux with X11 (XOrg / XFree86 4.3+)
- `setxkbmap` and `xkbcomp` installed

## License

Developed by Agentos for the National Information Communications Technology Development Authority.
