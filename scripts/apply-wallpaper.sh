#!/usr/bin/env bash
# Mengganti wallpaper untuk user GNOME aktif. Tidak memakai sudo dan tidak menulis /etc.
set -euo pipefail

ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
EVIDENCE_DIR="$ROOT_DIR/evidence"
IMAGE_PATH="${1:-}"

[[ -n "$IMAGE_PATH" ]] || { echo "GAGAL: pakai bash scripts/apply-wallpaper.sh path/ke/wallpaper.png" >&2; exit 2; }
[[ -f "$IMAGE_PATH" ]] || { echo "GAGAL: file gambar tidak ditemukan: $IMAGE_PATH" >&2; exit 2; }
command -v gsettings >/dev/null 2>&1 || { echo "GAGAL: gsettings tidak tersedia. Jalankan di desktop GNOME Ubuntu, bukan TTY/SSH." >&2; exit 3; }

IMAGE_ABS="$(CDPATH= cd -- "$(dirname -- "$IMAGE_PATH")" && pwd)/$(basename -- "$IMAGE_PATH")"
URI="file://$IMAGE_ABS"
mkdir -p "$EVIDENCE_DIR"

if [[ ! -f "$EVIDENCE_DIR/original-background.txt" ]]; then
  {
    echo "picture-uri=$(gsettings get org.gnome.desktop.background picture-uri)"
    echo "picture-uri-dark=$(gsettings get org.gnome.desktop.background picture-uri-dark)"
  } > "$EVIDENCE_DIR/original-background.txt"
fi

gsettings set org.gnome.desktop.background picture-uri "$URI"
gsettings set org.gnome.desktop.background picture-uri-dark "$URI"
printf 'PASS: wallpaper sesi pengguna diubah menjadi %s\n' "$URI"
printf 'Bukti awal tersimpan di %s\n' "$EVIDENCE_DIR/original-background.txt"
printf 'Untuk membatalkan: bash scripts/restore-wallpaper.sh\n'
