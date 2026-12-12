Temuan: splash_screen.svg ada di overlay tapi tidak dibuat generator dan tidak ada di manifest (38 vs 37). Dihapus, backup di evidence/splash_screen.svg.bak.

## Profil desktop (PA3-02)
- Source acuan: generator (desktop-profile.json dan panel_xml). Hasil: build/team-overlay/etc/skel/.config/xfce4 (8 file).
- Dipasang ke /etc/skel sebagai default akun baru; akun lama tidak ditimpa.
- Pemeriksaan data pribadi: grep '/home/|vertex@|monitor' pada profil menghasilkan nol temuan.
- Tidak diekspor: cache sesi, profil browser, keyring, kunci SSH, riwayat shell, seluruh home akun desain.
- Wallpaper diterapkan oleh team-session pada sesi pengguna, bukan lewat xfconf-query sebagai root.

## Kebijakan pengguna baru dan lama (PA3-03)
Default produk (dipasang ke akun baru lewat /etc/skel dan autostart):
1. Launcher produk di panel: Vertex Center, Terminal, Files, Welcome (launcher 7 sampai 10).
2. Identitas tampilan: banner shell Vertex OS, tema dan ikon, wallpaper default.
3. Konfigurasi terminal dan window manager bawaan produk (terminalrc dan xfwm4.xml).

Boleh diubah pengguna:
1. Ukuran dan posisi panel.
2. Wallpaper pilihan pribadi (tidak ditimpa ulang saat login).
3. Font dan warna terminal.

Kebijakan pengulangan: pembaruan produk hanya memperbarui default untuk akun baru. Akun lama dipertahankan; migrasi dilakukan manual dengan backup dan review.
Identitas tim tetap terjaga karena launcher fitur, banner, dan nama produk menjadi default, sedangkan penyesuaian visual tidak mengubah identitas itu.
Bukti kode: team-session memakai marker state profile-<profile_revision> (baris 14 sampai 15, 30) sehingga wallpaper pengguna tidak ditimpa tiap login. Menaikkan profile_revision akan menerapkan ulang default wallpaper dan harus dibahas dulu dampaknya.

## Uji negatif recipe (PA3-06)
Dijalankan di salinan repo (/tmp), repo asli tidak diubah. Semua keluar dengan exit 2.
1. wallpaper.png dihapus sebelum prepare: ditolak, "Source belum tersedia: wallpaper.png".
2. wallpaper.png diganti teks biasa: ditolak, "wallpaper.png bukan PNG".
3. File overlay diubah setelah prepare: plan menolak, "Source berubah setelah prepare: etc/trpl-custom-os-release".
Log lengkap: evidence/PA3-negatif-*.log.

## Source service (PA3, T09)
Source acuan service tetap template/generator yang dipakai recipe. configs/systemd/vertex-health.service dan services/vertex-health.sh adalah salinan hasil prepare untuk review, bukan source kedua yang diedit manual.
Keputusan privilege: DynamicUser=yes, NoNewPrivileges=yes, ProtectSystem=strict, ProtectHome=yes, PrivateTmp=yes. Service tidak membuka port jaringan.
Pemeriksaan tulis: services/vertex-health.sh tidak menulis ke disk (satu-satunya redirect hanya ke /dev/null), sehingga ProtectSystem=strict tidak memerlukan ReadWritePaths.
Bukti runtime di VM prototipe: Result=success, ExecMainStatus=0, User=vertex-health (evidence/PA3-health-privilege.txt).

## Keamanan dan resource (PA3-08)
- Firewall: UFW aktif, incoming deny, outgoing allow (evidence/PA3-ufw.txt).
- Port: semua listener TCP hanya di loopback; tidak ada listener dari produk tim. UDP 5353 milik Firefox dan avahi-daemon (mDNS). Bukti: evidence/PA3-ports.txt.
- vertex-health: berjalan sebagai user sementara (DynamicUser), Result=success, ExecMainStatus=0, keluaran VERTEX_READY (evidence/PA3-health-journal.log).
- Resource VM prototipe: RAM terpakai 7.1% saat boot (13:05) dan sekitar 47% saat desktop dipakai (3,6Gi dari 7,6Gi), disk 61%, load 0.24 saat service berjalan.
- Batasan yang belum selesai: bukti ini dari VM prototipe PA2; pengujian di VM bersih dan setelah penerapan ulang menunggu starter resmi dan penerapan T06.
- Uji negatif: lihat bagian PA3-06 (tiga kasus, semuanya exit 2, log di evidence/PA3-negatif-*.log).
- Pemulihan: kembali ke snapshot VirtualBox pa3-clean; file lama yang diganti recipe ada di folder backup yang dicetak saat apply. Setelah pulih, uji ulang login akun baru, desktop, fitur, dan service.
