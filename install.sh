#!/bin/bash
# Install the LCARS theme for Omarchy: theme, live frame plugin, sounds, terminal layer.
set -euo pipefail
cd "$(dirname "$0")"

THEME="$HOME/.config/omarchy/themes/lcars"
PLUGIN="$HOME/.config/omarchy/plugins/lcars-frame"
HOOKS="$HOME/.config/omarchy/hooks"
BIN="$HOME/.local/bin"
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/130 Safari/537.36"

need() { command -v "$1" >/dev/null || { echo "Missing: $1"; exit 1; }; }
for c in curl ffmpeg pw-play socat dbus-monitor jq; do need "$c"; done

echo "» Theme"
mkdir -p "$THEME"
cp -r theme/. "$THEME/"

echo "» Frame plugin"
mkdir -p "$PLUGIN"
cp -r plugin/lcars-frame/. "$PLUGIN/"

echo "» Scripts"
mkdir -p "$BIN"
install -m 755 bin/lcars-sounds bin/lcars-banner "$BIN/"

echo "» Hooks"
for d in theme-set.d post-boot.d battery-low.d; do
  mkdir -p "$HOOKS/$d"
  install -m 755 hooks/$d/* "$HOOKS/$d/"
done

echo "» Antonio font (SIL OFL)"
FONT_DIR="$HOME/.local/share/fonts/antonio"
if ! fc-list | grep -qi antonio; then
  mkdir -p "$FONT_DIR"
  curl -fsSL "https://github.com/google/fonts/raw/main/ofl/antonio/Antonio%5Bwght%5D.ttf" -o "$FONT_DIR/Antonio.ttf"
  fc-cache -f "$FONT_DIR" >/dev/null
fi

echo "» Sounds from trekcore.com (copyrighted; downloaded for your personal use, not redistributed)"
mkdir -p "$THEME/sounds"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
grep -v '^#' sounds.txt | while read -r name path; do
  [[ -z $name ]] && continue
  [[ -f "$THEME/sounds/$name.wav" ]] && continue
  if curl -fsSL -A "$UA" "https://www.trekcore.com/audio/$path" -o "$tmp/$name.mp3"; then
    ffmpeg -loglevel error -y -i "$tmp/$name.mp3" -ac 2 -ar 48000 "$THEME/sounds/$name.wav"
    echo "   $name"
  else
    echo "   $name: download failed (skipped)"
  fi
done

echo "» Shell layer (~/.bashrc)"
LINE='[[ $(cat ~/.local/state/omarchy/current/theme.name 2>/dev/null) == lcars ]] && source ~/.config/omarchy/themes/lcars/lcars.bash'
if ! grep -qF "themes/lcars/lcars.bash" "$HOME/.bashrc" 2>/dev/null; then
  cp "$HOME/.bashrc" "$HOME/.bashrc.bak.lcars.$(date +%s)" 2>/dev/null || true
  printf '\n# LCARS theme shell layer (prompt, banner, sounds) — only while the lcars theme is active\n%s\n' "$LINE" >> "$HOME/.bashrc"
fi

echo "» Enabling plugin and applying theme"
omarchy plugin enable lcars.frame >/dev/null
omarchy theme set lcars
omarchy restart shell >/dev/null 2>&1 || true

echo
echo "Engage. Switch back any time with: omarchy theme set <other-theme>"
