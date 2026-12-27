#!/bin/bash
TARGET_CLASS="steam_app_2928279954"

LAST_STATE=""

while true; do

  CLASS=$(hyprctl activewindow -j | jq -r '.class')

  if [ "$CLASS" == "$TARGET_CLASS" ]; then

    if [ "$LAST_STATE" != "wow" ]; then
      hyprctl dispatch 'hl.dsp.submap("wow_mode")'
      LAST_STATE="wow"
    fi
  else

    if [ "$LAST_STATE" != "normal" ]; then
      hyprctl dispatch 'hl.dsp.submap("reset")'
      LAST_STATE="normal"
    fi
  fi

  sleep 0.5
done
