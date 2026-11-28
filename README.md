# omarchy-lcars

An LCARS desktop for [Omarchy](https://omarchy.org): a live frame your tiled windows sit inside, Star Trek interface sounds, and a terminal that looks the part.

![LCARS on Omarchy](screenshot.png)

## What you get

**Live frame** (Omarchy shell plugin, replaces the top bar while the theme is active)
- **Top band** — one button per window on the current workspace; the focused one is lit. Click to focus. On the right: date, network, volume (click mutes, scroll adjusts), battery, `MENU`, `POWER`.
- **Left column** — workspaces as blocks labelled with the apps on them; the active one grows and lights up. Live CPU, memory and network gauges.
- **Bottom band** — `TERMINAL`, `BROWSER`, `FILES`, `APPS`, `SYSTEM` launch buttons, stardate and clock.
- The frame reserves screen edges like a bar, so windows tile inside it — nothing is drawn over or behind them.

**Sounds** — beeps for workspace switches, windows opening/closing, notifications (urgent ones hail), failed commands, long commands finishing, boot and low battery. Silent under any other theme. `lcars-sounds mute` / `unmute`.

**Terminal** — a starship prompt built from LCARS panel blocks, a startup banner with stardate and system readout.

**Look** — black field, orange / peach / lavender / periwinkle palette, opaque windows with solid orange focus borders, Antonio condensed type.

Everything is gated on the active theme: `omarchy theme set <other>` puts your old setup back, top bar included.

## Install

```bash
git clone https://github.com/Drache93/omarchy-lcars
cd omarchy-lcars
./install.sh
```

Needs: `curl ffmpeg pw-play socat dbus-monitor jq` (all present on a stock Omarchy install). Uses `foot` + `bash` + `starship` for the terminal layer.

### Sounds

The sound effects are © Paramount / CBS and are **not included in this repo**. `install.sh` downloads them from [TrekCore](https://www.trekcore.com/audio/) to your machine for personal use; `sounds.txt` lists which clip plays for which event — swap paths there (or drop your own `.wav` files into `~/.config/omarchy/themes/lcars/sounds/`) to change them.

### Window transparency

If you've made windows see-through in `~/.config/hypr/looknfeel.lua`, that rule loads after themes and wins. Wrap it so LCARS stays opaque:

```lua
local f = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name")
local theme = f and f:read("l") or ""
if f then f:close() end
if theme ~= "lcars" then
  o.window(".*", { opacity = "0.86 0.82" })
end
```

## Uninstall

```bash
omarchy theme set tokyo-night   # or any other theme
./uninstall.sh
```

## Layout

| Path | Installs to |
|---|---|
| `theme/` | `~/.config/omarchy/themes/lcars/` |
| `plugin/lcars-frame/` | `~/.config/omarchy/plugins/lcars-frame/` |
| `bin/` | `~/.local/bin/` |
| `hooks/` | `~/.config/omarchy/hooks/` |
| `tools/frame-wallpaper.py` | optional: renders a static LCARS frame wallpaper SVG |

LCARS is a Star Trek design language; this is a fan project, not affiliated with Paramount.

MIT licensed (code only).
