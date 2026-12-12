Temuan: splash_screen.svg ada di overlay tapi tidak dibuat generator dan tidak ada di manifest (38 vs 37). Dihapus, backup di evidence/splash_screen.svg.bak.

## Profil desktop (PA3-02)
- Source acuan: generator (desktop-profile.json dan panel_xml). Hasil: build/team-overlay/etc/skel/.config/xfce4 (8 file).
- Dipasang ke /etc/skel sebagai default akun baru; akun lama tidak ditimpa.
- Pemeriksaan data pribadi: grep '/home/|vertex@|monitor' pada profil menghasilkan nol temuan.
- Tidak diekspor: cache sesi, profil browser, keyring, kunci SSH, riwayat shell, seluruh home akun desain.
- Wallpaper diterapkan oleh team-session pada sesi pengguna, bukan lewat xfconf-query sebagai root.
