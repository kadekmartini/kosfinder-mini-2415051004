
# KosFinder Mini

Aplikasi sederhana berbasis Flutter untuk menampilkan dan mencari informasi kos menggunakan data dummy.

## Identitas Pengembang

- Nama: Kadek Martini Aristianti
- NIM: 2415051004
- Kelas: PTI 5C

## Deskripsi Aplikasi

KosFinder Mini merupakan aplikasi sederhana yang dikembangkan menggunakan Flutter sebagai project praktikum Pemrograman Mobile.

Aplikasi ini menampilkan enam contoh data kos yang terdiri dari nama kos, harga sewa per bulan, dan lokasi.

Seluruh data disimpan secara lokal di dalam kode aplikasi. Project ini tidak menggunakan backend, database, maupun API.

## Fitur Aplikasi

1. Menampilkan enam data kos dummy.
2. Menampilkan nama, harga, dan lokasi kos.
3. Mencari kos berdasarkan nama.
4. Mendukung pencarian tanpa membedakan huruf besar dan kecil.
5. Menambahkan dan menghapus kos dari favorit.
6. Menampilkan pesan "Kos tidak ditemukan" apabila hasil pencarian kosong.

## Teknologi yang Digunakan

- Flutter
- Dart
- Visual Studio Code
- Git dan GitHub
- GitHub Copilot Free

## Cara Menjalankan Aplikasi

Pastikan Flutter SDK dan Google Chrome sudah terpasang.

Buka terminal pada folder project, kemudian jalankan:

```bash
flutter pub get
```

Jalankan aplikasi pada Chrome:

```bash
flutter run -d chrome
```

## Pengujian

Pemeriksaan kode:

```bash
flutter analyze
```

Pengujian otomatis:

```bash
flutter test --reporter expanded
```

## Catatan

Data kos yang digunakan merupakan data dummy untuk keperluan praktikum.

Status favorit hanya disimpan selama aplikasi berjalan dan belum menggunakan penyimpanan permanen.
