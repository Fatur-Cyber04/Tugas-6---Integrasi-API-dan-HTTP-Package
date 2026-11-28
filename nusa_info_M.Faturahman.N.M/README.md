# NusaInfo

Aplikasi Flutter sederhana untuk menampilkan, melihat detail, dan membuat pengumuman
menggunakan package `http` dan API [JSONPlaceholder](https://jsonplaceholder.typicode.com).

## Fitur

- **Home Screen**: daftar pengumuman dari `GET /posts` memakai `FutureBuilder` dan `ListView.builder`, lengkap dengan indikator loading, pesan error, tombol "Coba Lagi", dan `RefreshIndicator` (tarik untuk memuat ulang).
- **Detail Screen**: isi pengumuman dan daftar komentar dari `GET /posts/{id}/comments`.
- **Add Post Screen**: form judul dan isi dengan validasi `GlobalKey<FormState>`, dikirim lewat `POST /posts` memakai `jsonEncode()`.
- **SnackBar** di Home Screen setelah pengumuman berhasil dibuat (`await Navigator.push()`).

## Struktur Folder

```
lib/
├── models/
│   └── post.dart
├── services/
│   └── post_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── detail_screen.dart
│   └── add_post_screen.dart
└── main.dart
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Screenshot

### Home Screen
Daftar pengumuman berhasil dimuat dari API.

![Home Screen](screenshots/home.png)

### Detail Screen
Isi pengumuman beserta daftar komentarnya.

![Detail Screen](screenshots/detail.png)

### Add Post Screen
Form untuk membuat pengumuman baru.

![Add Post Screen](screenshots/add.png)

### SnackBar setelah pengumuman berhasil dibuat
Muncul di Home Screen setelah data berhasil dikirim.

![SnackBar](screenshots/snackbar.png)

### Pesan error saat internet mati
Menampilkan pesan error dan tombol "Coba Lagi".

![Error](screenshots/error.png)

## Catatan

JSONPlaceholder hanya mensimulasikan `POST`. Pengumuman baru dibalas status 201
tetapi tidak benar-benar tersimpan, sehingga tidak muncul di daftar setelah dimuat ulang.
