#!/usr/bin/env bash
# Project Mustafar — Monatlicher Restic-Integritätscheck (Lokal + Google Drive)
set -u

PW="$HOME/.config/restic/password"
export GOGC=20
errors=""

if mountpoint -q /mnt/backup; then
  if ! restic -r /mnt/backup/mustafar --password-file "$PW" check --read-data-subset=10%; then
    errors+="• Lokal (/mnt/backup/mustafar) fehlgeschlagen\n"
  fi
else
  errors+="• /mnt/backup ist nicht gemountet\n"
fi

if ! restic -r rclone:gdrive:Backups/mustafar --password-file "$PW" check --read-data-subset=5%; then
  errors+="• Cloud (Google Drive) fehlgeschlagen\n"
fi

if [[ -n "$errors" ]]; then
  notify-send -u critical -a "Restic Backup" "⚠ Backup-Check fehlgeschlagen!" "$(printf '%b' "$errors")"
  exit 1
else
  notify-send -u low -a "Restic Backup" "Restic Check OK" "Lokal (10 %) & Google Drive (5 %) fehlerfrei geprüft."
fi
