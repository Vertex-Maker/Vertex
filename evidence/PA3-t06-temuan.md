# Temuan T06 (VM bersih dari snapshot pa3-clean)

- Tidak ada install.sh/configure.sh starter di repo; paket dipasang manual dan apply dijalankan lewat recipe.py.
- Baseline pa3-clean sudah berisi salinan proyek lama (~/trpl-customos-project).
- Hostname clone sama dengan VM dev (vertex-os-dev).
- apply memberi peringatan: boot BIOS/Legacy, lanjut karena mode vm.
- Pada akun baru (ujibaru), ikon "Rumah" menimpa teks "Vertex OS" di wallpaper.
- Hasil: apply changed=6, tes studio berjalan tanpa error, ufw aktif (incoming deny).
- apt update gagal menjangkau id.archive.ubuntu.com (peringatan), tetapi git, python3, dan inkscape sudah terpasang.

## Keputusan otomasi (starter tidak tersedia)

- Kit PA3 dari dosen tidak disediakan. Starter resmi (scripts/install.sh, configure.sh, post-install.sh, scripts/lib/common.sh) tidak disediakan, sehingga tidak ada helper starter yang bisa direview.
- Entry point otomasi kelompok: tools/team-studio/recipe.py (prepare, plan, apply --mode vm, opsi --dry-run dan --confirm-snapshot).
- Pemasangan paket masih manual berdasarkan packages/custom.list.
- Review untuk PA3-04 dan PA3-05 dilakukan pada recipe.py beserta tests/test-recipe.py.
