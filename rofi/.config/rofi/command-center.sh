#!/usr/bin/env bash
# Project Mustafar — Rofi Script Mode (Home Assistant via Label "rofi" + Desktop Controls)
set -euo pipefail

HA_URL="https://smarthome.home.borynsky.de"
HA_TOKEN="$(cat "$HOME/.config/mustafar-secrets/ha-token")"

# Aktion ausführen, wenn ein Eintrag gewählt wurde
if [[ $# -gt 0 ]]; then
  entity="${ROFI_INFO:-}"
  chosen="$1"

  if [[ "$entity" == "__dnd__" ]]; then
    swaync-client -d -sw >/dev/null 2>&1 &
  elif [[ -n "$entity" ]]; then
    domain="${entity%%.*}"
    case "$domain" in
    scene | script) action="$domain/turn_on" ;;
    button) action="button/press" ;;
    *) action="homeassistant/toggle" ;;
    esac
    (
      curl -sS -X POST \
        -H "Authorization: Bearer $HA_TOKEN" \
        -H "Content-Type: application/json" \
        -d "{\"entity_id\":\"$entity\"}" \
        "$HA_URL/api/services/$action" >/dev/null
      command -v notify-send >/dev/null && notify-send -t 2000 "Mustafar" "$chosen"
    ) >/dev/null 2>&1 &
  fi
  exit 0
fi

# Liste für Rofi ausgeben (nur Entitäten mit Home-Assistant-Label "rofi")
printf '\0prompt\x1fMUSTAFAR\n'
printf '⏾ SwayNC: Bitte nicht stören umschalten\0info\x1f__dnd__\n'

TEMPLATE='[{% for e in label_entities("rofi") %}{% set s = states(e) %}{% if s not in ["unavailable", "unknown"] %}{"id": {{ e | tojson }}, "name": {{ (state_attr(e, "friendly_name") or e) | tojson }}, "state": {{ s | tojson }}},{% endif %}{% endfor %}null]'

curl -sS -X POST \
  -H "Authorization: Bearer $HA_TOKEN" \
  -H "Content-Type: application/json" \
  -d "$(jq -nc --arg t "$TEMPLATE" '{template: $t}')" \
  "$HA_URL/api/template" |
  jq -r '
  .[] | select(. != null)
  | (.id | split(".")[0]) as $dom
  | (if ($dom == "scene" or $dom == "script" or $dom == "button") then "▶"
     elif .state == "on" then "●"
     else "○" end) as $icon
  | "\($icon) \(.name)\u0000info\u001f\(.id)"
' | sort -k2
