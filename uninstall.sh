#!/bin/bash
# Remove the LCARS theme. Switch to another theme first (e.g. omarchy theme set tokyo-night).
set -uo pipefail
if [[ $(cat ~/.local/state/omarchy/current/theme.name 2>/dev/null) == lcars ]]; then
  echo "Switch to another theme first: omarchy theme set <name>"; exit 1
fi
omarchy plugin disable lcars.frame >/dev/null 2>&1
~/.local/bin/lcars-sounds stop 2>/dev/null
rm -rf ~/.config/omarchy/plugins/lcars-frame ~/.config/omarchy/themes/lcars
rm -f ~/.local/bin/lcars-sounds ~/.local/bin/lcars-banner ~/.config/omarchy/hooks/*/50-lcars-*
sed -i '/LCARS theme shell layer/d; /themes\/lcars\/lcars.bash/d' ~/.bashrc
echo "LCARS removed. The Antonio font stays in ~/.local/share/fonts/antonio."
