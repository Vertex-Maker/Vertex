#!/usr/bin/env bash
# Memulihkan nilai wallpaper GNOME yang disimpan oleh apply-wallpaper.sh.
set -euo pipefail
command -v gsettings >/dev/null 2>&1 || { echo "GAGAL: gsettings tidak tersedia." >&2; exit 3; }
ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
SAVED="$ROOT_DIR/evidence/original-background.txt"
[[ -f "$SAVED" ]] || { echo "GAGAL: backup wallpaper tidak ditemukan: $SAVED" >&2; exit 4; }
while IFS='=' read -r key value; do
  case "$key" in
    picture-uri|picture-uri-dark) gsettings set org.gnome.desktop.background "$key" "$value" ;;
  esac
done < "$SAVED"
printf 'PASS: preferensi wallpaper GNOME dipulihkan dari backup.\n'
