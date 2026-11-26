#!/usr/bin/env bash
# Claude Code status line, powerline style (same look as the PS1 in ~/.profile).
# Claude Code pipes session JSON on stdin; see
# https://code.claude.com/docs/en/statusline.md for the fields.
#
#  model effort  dir  ctx 23%  5h 41% ↻1h12m  7d 18% ↻Thu 09:00
#
# ctx is blue, 5h green, 7d yellow; any of them turns red at 85%. rate_limits is only
# present on Pro/Max subscriptions, after the first reply in a session.

input=$(cat)

IFS=$'\x1f' read -r model effort dir ctx h5 h5_reset d7 d7_reset cost < <(
  jq -r '[
      (.model.display_name // "?"),
      (.effort.level // ""),
      (.workspace.current_dir // .cwd // ""),
      (.context_window.used_percentage // ""),
      (.rate_limits.five_hour.used_percentage // ""),
      (.rate_limits.five_hour.resets_at // ""),
      (.rate_limits.seven_day.used_percentage // ""),
      (.rate_limits.seven_day.resets_at // ""),
      (.cost.total_cost_usd // "")
    ] | map(tostring) | join("\u001f")' <<<"$input"
)

SEP=$''
RESET=$'\e[0m'
out=""
prev_bg=""

# seg BG FG TEXT — BG/FG are ANSI color numbers 0-7.
seg() {
  local bg=$1 fg=$2 text=$3
  if [ -n "$prev_bg" ]; then
    out+=$'\e[3'"${prev_bg}"$'m\e[4'"${bg}m${SEP}"
  fi
  out+=$'\e[4'"${bg}"$'m\e[3'"${fg}m ${text} "
  prev_bg=$bg
}

finish() {
  [ -n "$prev_bg" ] && out+="${RESET}"$'\e[3'"${prev_bg}m${SEP}"
  printf '%s%s' "$out" "$RESET"
}

# Background for a usage segment: its own color, or red at 85% and above.
level_bg() {
  local p=${1%.*} color=$2
  if [ "${p:-0}" -ge 85 ]; then echo 1; else echo "$color"; fi
}

# Time until an epoch timestamp, e.g. "1h12m" or "23m".
until_epoch() {
  local s=$(( $1 - $(date +%s) ))
  [ "$s" -lt 0 ] && s=0
  if [ "$s" -ge 3600 ]; then
    printf '%dh%02dm' $((s / 3600)) $((s % 3600 / 60))
  else
    printf '%dm' $((s / 60))
  fi
}

seg 5 0 "$model${effort:+ $effort}"

short_dir=${dir/#$HOME/\~}
seg 6 0 "${short_dir##*/}"

if [ -n "$ctx" ]; then
  seg "$(level_bg "$ctx" 4)" 7 "ctx ${ctx%.*}%"
fi

if [ -n "$h5" ]; then
  t="5h ${h5%.*}%"
  [ -n "$h5_reset" ] && t+=" ↻$(until_epoch "${h5_reset%.*}")"
  seg "$(level_bg "$h5" 2)" 0 "$t"
fi

if [ -n "$d7" ]; then
  t="7d ${d7%.*}%"
  [ -n "$d7_reset" ] && t+=" ↻$(date -d "@${d7_reset%.*}" '+%a %H:%M')"
  seg "$(level_bg "$d7" 3)" 0 "$t"
fi

# No subscription limits (API key billing): show session cost instead.
if [ -z "$h5" ] && [ -z "$d7" ] && [ -n "$cost" ]; then
  seg 0 7 "$(printf '$%.2f' "$cost")"
fi

finish
