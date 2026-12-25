# Honey and Cakery

Aplikasi katalog dan pengelolaan produk bakery berbasis Flutter. Pengguna dapat melihat daftar produk, memfilter berdasarkan kategori, melihat detail produk, serta menambahkan, mengubah, dan menghapus produk (CRUD). Data produk tersimpan secara lokal di perangkat sehingga tetap tersedia setelah aplikasi ditutup.

## Identitas Pengembang

- **Nama:** Dea Putri
- **NIM:** 701240112
- **Kelas:** SI 5D
- **Program Studi:** Sistem Informasi
- **Universitas:** UIN Sulthan Thaha Saifuddin Jambi
- **Mata Kuliah:** Pemrograman Mobile
- **Dosen Pengampu:** Ahmad Nasukha, S.Hum., M.S.I.

## Fitur Utama

1. **Login dan Registrasi** — halaman masuk dan pendaftaran pengguna dengan validasi form.
2. **Beranda / Katalog Produk** — daftar produk bakery dengan filter kategori.
3. **Detail Produk** — informasi lengkap produk yang dipilih.
4. **Kelola Produk (CRUD)** — tambah, ubah, dan hapus produk dengan konfirmasi.
5. **Validasi Form** — nama produk, kategori, dan harga wajib valid sebelum disimpan.
6. **Penyimpanan Lokal** — data produk disimpan di perangkat menggunakan SharedPreferences.
7. **Tentang Aplikasi** — informasi aplikasi dan identitas pengembang.

## Teknologi yang Digunakan

- Flutter (Dart)
- Material Design
- SharedPreferences (penyimpanan lokal)
- Image Picker (memilih gambar produk)

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Build APK Release

```bash
flutter build apk --release
```

File APK hasil build berada di `build/app/outputs/flutter-apk/app-release.apk`.

## Screenshot Aplikasi

![Beranda](screenshots/beranda.png)
![Detail Produk](screenshots/detail.png)
![Kelola Produk](screenshots/kelola.png)
![Form Produk](screenshots/form.png)
![Tentang Aplikasi](screenshots/tentang.png)

## Tautan

- **APK Release:** menyusul
- **Video Presentasi:** menyusul
-