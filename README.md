# INDO FOLLOWERS — Flutter starter

Aplikasi dashboard Android untuk membantu pertumbuhan Instagram secara organik.
Tidak menggunakan bot, pembelian followers, scraping, atau pengumpulan password.

## Fitur pada starter
- Dashboard futuristik gelap dengan aksen neon.
- Input username lokal (tidak dikirim ke server).
- Generator caption sederhana.
- Kumpulan hashtag bertema Indonesia.
- Checklist evaluasi mingguan.
- Catatan keamanan dan pertumbuhan organik.

## Membuat APK
1. Install Flutter SDK dan Android Studio.
2. Ekstrak ZIP ini.
3. Buka terminal di folder `indo_followers`.
4. Jalankan:
   ```bash
   flutter create . --platforms=android
   flutter pub get
   flutter run
   ```
5. Untuk APK release:
   ```bash
   flutter build apk --release
   ```
   File APK akan dibuat di `build/app/outputs/flutter-apk/app-release.apk`.

## Catatan
Ini adalah starter project/source code, bukan APK yang sudah dikompilasi.
Untuk publikasi, siapkan nama paket, ikon, kebijakan privasi, dan pengujian perangkat.
Followers tidak dapat dijamin permanen; pertumbuhan organik bergantung pada minat audiens dan kualitas konten.
