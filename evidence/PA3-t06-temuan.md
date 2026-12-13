# Temuan T06 (VM bersih dari snapshot pa3-clean)

- Tidak ada install.sh/configure.sh starter di repo; paket dipasang manual dan apply dijalankan lewat recipe.py.
- Baseline pa3-clean sudah berisi salinan proyek lama (~/trpl-customos-project).
- Hostname clone sama dengan VM dev (vertex-os-dev).
- apply memberi peringatan: boot BIOS/Legacy, lanjut karena mode vm.
- Pada akun baru (ujibaru), ikon "Rumah" menimpa teks "Vertex OS" di wallpaper.
- Hasil: apply changed=6, tes studio berjalan tanpa error, ufw aktif (incoming deny).
- apt update gagal menjangkau id.archive.ubuntu.com (peringatan), tetapi git, python3, dan inkscape sudah terpasang.
