#!/usr/bin/env bash
# Buatan kelompok, BUKAN starter resmi
CMD=/usr/local/lib/vertex-os/feature-self-test

if [ "$EUID" -eq 0 ]; then
  echo "BLOCKED: jalankan sebagai user biasa"
  exit 2
fi

if [ ! -x "$CMD" ]; then
  echo "FAIL REQ-APP-01: fitur tidak tersedia"
  exit 1
elif "$CMD"; then
  echo "PASS REQ-APP-01: tes fitur lulus"
else
  echo "FAIL REQ-APP-01: tes fitur gagal"
  exit 1
fi

# Kasus tambahan: folder kosong -> daftar kosong
if python3 - <<'PY'
import importlib.util, tempfile
from pathlib import Path
spec = importlib.util.spec_from_file_location('f', '/usr/local/lib/vertex-os/team-feature.py')
f = importlib.util.module_from_spec(spec)
spec.loader.exec_module(f)
with tempfile.TemporaryDirectory() as d:
    assert f.library(Path(d)) == []
PY
then
  echo "PASS KASUS-TIM: folder kosong"
else
  echo "FAIL KASUS-TIM: folder kosong"
  exit 1
fi
