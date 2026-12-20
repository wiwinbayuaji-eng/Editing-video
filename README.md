# Aplikasi Editing Video — versi APK

Proyek Flutter ini membungkus aplikasi editing video versi web
(`assets/index.html`) menjadi aplikasi Android yang bisa dipasang di HP.

## Cara build APK lewat Codemagic (dari HP, tanpa komputer)

1. Ekstrak ZIP ini di HP.
2. Buat repositori baru di GitHub (github.com), lalu unggah SEMUA isi folder
   `aplikasi-editing-video-flutter` ke repositori itu. Pastikan `codemagic.yaml`
   dan `pubspec.yaml` berada di root (paling atas) repositori, sejajar.
3. Buka codemagic.io, daftar/masuk dengan akun GitHub.
4. Pilih "Add application" -> pilih repositori tadi -> Codemagic akan membaca
   `codemagic.yaml` secara otomatis.
5. Tekan "Start new build", tunggu sampai selesai.
6. Di bagian Artifacts, unduh file `app-debug.apk`, lalu pasang di HP.
   (Izinkan "instal dari sumber tidak dikenal" bila diminta Android.)

## Catatan jujur

- Ini APK debug/unsigned untuk dipakai di HP sendiri, bukan untuk Play Store.
- Build pertama belum pernah dijalankan di mana pun; kalau gagal, kirim log
  error-nya ke Muse untuk diperbaiki.
- Impor file dari dalam WebView Android kadang terbatas: bila tombol impor
  tidak membuka pemilih file, itu keterbatasan bungkus WebView — versi web di
  browser tetap yang paling lengkap untuk impor/render.
- Render video di HP tetap berat; gunakan 720p.
