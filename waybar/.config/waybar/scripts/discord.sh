#!/bin/bash

# Sucht nach dem WebCord-Fenster in Hyprland
webcord_window=$(hyprctl clients -j | jq '.[] | select(.class == "WebCord" or .class == "webcord")' 2>/dev/null)

if [ -z "$webcord_window" ]; then
  # WebCord läuft nicht -> Modul unsichtbar
  echo '{"text": "", "class": "none"}'
  exit 0
fi

# Holt den aktuellen Titel des Fensters
title=$(echo "$webcord_window" | jq -r '.title')

# Sucht nach dem Muster [Zahl] im Titel
if [[ "$title" =~ \[([0-9]+)\] ]]; then
  # Extrahiert die Zahl aus den eckigen Klammern via Bash-Rematch
  count="${BASH_REMATCH[1]}"
  echo "{\"text\": \" $count\", \"class\": \"unread\"}"
else
  # WebCord läuft, aber keine ungelesenen Pings
  echo '{"text": " ", "class": "active"}'
fi
