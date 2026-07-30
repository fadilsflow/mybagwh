# MyBagWH

MyBagWH adalah aplikasi e-commerce tas berbasis Flutter untuk Android dan Web.
Aplikasi menyediakan katalog tote, handbag, crossbody, backpack, wishlist,
keranjang, checkout, pelacakan pesanan, ulasan, dan dashboard admin.

## Teknologi

- Flutter 3.35 / Dart 3.9
- Firebase Core, Authentication, dan Cloud Firestore
- Provider dan GoRouter
- SQLite sebagai cache lokal

## Menjalankan aplikasi

1. Pasang Flutter sesuai versi stabil yang mendukung Dart `^3.9.2`.
2. Salin konfigurasi lingkungan:

   ```bash
   cp .env.example .env
   ```

3. Ambil dependency:

   ```bash
   flutter pub get
   ```

4. Jalankan target yang diinginkan:

   ```bash
   flutter run
   flutter run -d chrome
   ```

Firebase sudah diarahkan ke project `liquid-virtue-406311`. File konfigurasi
client Firebase disimpan di repository agar clone baru dapat langsung
terhubung. Kunci API Firebase client bukan kredensial admin; akses data tetap
dikendalikan oleh `firestore.rules`.

## Validasi

```bash
flutter analyze
flutter test
dart run tools/firebase_smoke_test.dart
flutter build web --release
flutter build apk --debug
```

Jika koleksi `products` di Firestore masih kosong, aplikasi otomatis memakai
katalog tas bawaan dari `lib/features/product/data/bag_catalog.dart`.

## Identitas aplikasi

- Nama produk: MyBagWH
- Package Dart: `mybagwh`
- Android application ID: `com.fadilsflow.mybagwh`
- Firebase project: `liquid-virtue-406311`
