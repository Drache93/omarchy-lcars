# LCARS shell layer. Sourced from ~/.bashrc only while the lcars theme is active.
export STARSHIP_CONFIG="$HOME/.config/omarchy/themes/lcars/starship.toml"

# Sounds: error beep on failure (not Ctrl-C), chime when a command over 10s finishes.
__lcars_t0=""
PS0='${__lcars_t0:$((__lcars_t0=SECONDS,0)):0}'"${PS0-}"
__lcars_precmd() {
  local rc=$? dt=0
  [[ -n $__lcars_t0 ]] && dt=$((SECONDS - __lcars_t0))
  if [[ -n $__lcars_t0 ]]; then
    if (( rc != 0 && rc != 130 && rc != 148 )); then
      lcars-sounds play error >/dev/null 2>&1 &
    elif (( dt >= 10 )); then
      lcars-sounds play theme-set >/dev/null 2>&1 &
    fi
  fi
  __lcars_t0=""
  return $rc
}
PROMPT_COMMAND="__lcars_precmd${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

if [[ -z $LCARS_NO_BANNER ]] && command -v lcars-banner >/dev/null; then lcars-banner; fi
true
