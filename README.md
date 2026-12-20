# tugas9_mobile

Aplikasi Flutter autentikasi pengguna dengan Firebase Authentication.

## Menjalankan aplikasi

1. Siapkan proyek Firebase dan aktifkan metode Email/Password di Firebase Console.
2. Sediakan konfigurasi Firebase default untuk platform yang dijalankan:
   `google-services.json` di `android/app/` dan `GoogleService-Info.plist` di
   proyek Xcode Runner. Untuk Flutter Web, Firebase perlu diinisialisasi dengan
   opsi Firebase Web sebelum dijalankan.
3. Jalankan perintah berikut dari direktori proyek:

   ```sh
   flutter pub get
   flutter run
   ```

Jika konfigurasi Firebase belum tersedia, aplikasi akan menampilkan pesan
konfigurasi dan autentikasi belum dapat digunakan.

## Pemeriksaan

```sh
flutter analyze
flutter test
```
