#!/usr/bin/env bash
# Debounced 1-hour auto-clear for SwayNC
PID_FILE="/tmp/swaync-autoclear.pid"

if [ -f "$PID_FILE" ]; then
    kill "$(cat "$PID_FILE")" 2>/dev/null || true
fi

(sleep 3600 && swaync-client -C) >/dev/null 2>&1 &
echo $! > "$PID_FILE"