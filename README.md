# Latihan Responsi Flutter

## Identitas Mahasiswa
- Nama : Rizky Anugrah Djati
- NIM : 123230054
- Kelas : IF-D

---

## Deskripsi Aplikasi
Aplikasi ini merupakan aplikasi toko online sederhana berbasis Flutter yang menggunakan API eksternal dari DummyJSON untuk menampilkan daftar produk. Aplikasi dilengkapi fitur login, session login, detail produk, cart, dan local database menggunakan Hive.

API:
https://dummyjson.com/products

---

## Fitur Aplikasi

### Login
- Username bebas
- Password menggunakan NIM mahasiswa
- Session login menggunakan SharedPreferences

### Home
- Menampilkan list produk dari API eksternal
- Menampilkan gambar, nama, harga, dan stok produk
- Tombol cart
- Bottom navigation

### Detail Produk
- Menampilkan detail lengkap produk
- Quantity produk (+/-)
- Add to Cart

### Cart
- Menampilkan produk yang dimasukkan user
- Total harga checkout
- Delete item cart
- Data cart berbeda setiap user login

### Profile
- Menampilkan username
- Kesan & pesan
- Logout

---

## Library yang Digunakan

```yaml
http
shared_preferences
hive
hive_flutter
get

lib/
│
├── models/
│   ├── product_model.dart
│   └── cart_model.dart
│
├── pages/
│   ├── login_page.dart
│   ├── main_page.dart
│   ├── home_page.dart
│   ├── detail_page.dart
│   ├── cart_page.dart
│   └── profile_page.dart
│
├── services/
│   ├── api_service.dart
│   └── session_service.dart
│
└── main.dart

Teknologi
Flutter
Hive Database
Shared Preferences
REST API
