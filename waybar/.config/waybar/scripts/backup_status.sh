#!/usr/bin/env bash
# Project Mustafar — Waybar Restic backup status (local + cloud)
set -u

# Read Mustafar colors directly from generated colors.css (no hardcoding)
get_color() {
  awk -v name="$1" '$1 == "@define-color" && $2 == name { gsub(/;/, "", $3); print $3 }' ~/.config/mustafar/colors.css
}

C_OK=$(get_color green)
C_RUN=$(get_color holo_cyan)
C_ERR=$(get_color sith_crimson)
C_MUTED=$(get_color muted)

check_svc() {
  local svc="$1"
  local active result human
  active=$(systemctl --user show -p ActiveState --value "$svc" 2>/dev/null || echo "unknown")
  result=$(systemctl --user show -p Result --value "$svc" 2>/dev/null || echo "unknown")
  human=$(systemctl --user show -p ExecMainExitTimestamp --value "$svc" 2>/dev/null || echo "never")
  [[ -z "$human" ]] && human="not run yet"

  if [[ "$active" == "activating" || "$active" == "active" ]]; then
    echo "running|<span color='$C_RUN'><b>RUNNING...</b></span>"
  elif [[ "$result" != "success" ]]; then
    echo "critical|<span color='$C_ERR'><b>ERROR ($result)</b></span>"
  else
    echo "ok|<span color='$C_OK'><b>OK</b></span> <span color='$C_MUTED'>($human)</span>"
  fi
}

IFS='|' read -r loc_state loc_txt < <(check_svc restic-backup.service)
IFS='|' read -r cld_state cld_txt < <(check_svc restic-cloud.service)

if [[ "$loc_state" == "critical" || "$cld_state" == "critical" ]]; then
  text="BKP ✕"
  cls="critical"
elif [[ "$loc_state" == "running" || "$cld_state" == "running" ]]; then
  text="BKP ↻"
  cls="running"
else
  text="BKP ✓"
  cls="ok"
fi

tooltip=$(printf "Local:  %s\nCloud:  %s\n<span color='%s'>(Click for systemd details)</span>" "$loc_txt" "$cld_txt" "$C_MUTED")
jq -nc --arg text "$text" --arg tooltip "$tooltip" --arg cls "$cls" \
  '{text: $text, tooltip: $tooltip, class: $cls}'