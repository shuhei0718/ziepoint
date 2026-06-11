# 📚 Implementasi REST API CRUD dengan Express.js dan Flutter

Project ini terdiri dari dua bagian:
- **Backend**: REST API menggunakan Express.js + MySQL
- **Frontend**: Aplikasi mobile Flutter yang terhubung ke API

---

## 🗂️ Struktur Project

```
rest-api-siswa-project/
├── api-siswa-node/          ← Backend Express.js
│   ├── app.js               ← File utama server
│   ├── package.json
│   └── database.sql         ← Script SQL setup database
│
└── siswa_app/               ← Flutter App
    ├── pubspec.yaml
    └── lib/
        ├── main.dart
        ├── models/
        │   └── siswa.dart
        ├── services/
        │   └── api_service.dart
        └── screens/
            ├── home_screen.dart
            └── form_screen.dart
```

---

## ⚙️ SETUP BACKEND (Express.js)

### 1. Buat Database MySQL

Buka MySQL / phpMyAdmin, lalu jalankan:

```sql
CREATE DATABASE db_sekolah;
USE db_sekolah;

CREATE TABLE siswa (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  nama  VARCHAR(100) NOT NULL,
  kelas VARCHAR(50)  NOT NULL,
  nis   VARCHAR(40)  UNIQUE NOT NULL
);
```

### 2. Install Dependencies

```bash
cd api-siswa-node
npm install express mysql2 cors body-parser
```

### 3. Sesuaikan Konfigurasi Database di app.js

Buka `app.js` dan ubah bagian ini:
```js
const db = mysql.createConnection({
  host     : 'localhost',
  user     : 'root',     // ← username MySQL kamu
  password : '',          // ← password MySQL kamu
  database : 'db_sekolah',
});
```

### 4. Jalankan Server

```bash
node app.js
```

Server berjalan di: `http://localhost:3000`

---

## 🧪 Endpoint API

| Method | Endpoint       | Deskripsi             |
|--------|----------------|-----------------------|
| GET    | /siswa         | Ambil semua siswa     |
| GET    | /siswa/:id     | Ambil siswa by ID     |
| POST   | /siswa         | Tambah siswa baru     |
| PUT    | /siswa/:id     | Update data siswa     |
| DELETE | /siswa/:id     | Hapus siswa           |

### Contoh Body (POST / PUT)
```json
{
  "nama": "Budi Santoso",
  "kelas": "X IPA 1",
  "nis": "2024001"
}
```

---

## 📱 SETUP FLUTTER

### 1. Buat Project Flutter Baru

```bash
flutter create siswa_app
cd siswa_app
```

### 2. Copy Semua File

Salin isi folder `siswa_app/` dari project ini ke dalam project Flutter kamu:
- `pubspec.yaml` → ganti isinya
- Semua file di `lib/` → copy dan replace

### 3. Install Package

```bash
flutter pub get
```

### 4. Sesuaikan URL API

Buka `lib/services/api_service.dart` dan sesuaikan:

```dart
// Jika pakai Android Emulator:
static const String baseUrl = 'http://10.0.2.2:3000';

// Jika pakai iOS Simulator:
static const String baseUrl = 'http://localhost:3000';

// Jika pakai HP Fisik (harus 1 WiFi dengan komputer):
static const String baseUrl = 'http://192.168.x.x:3000'; // IP komputer kamu
```

### 5. Tambahkan izin Internet (Android)

Buka `android/app/src/main/AndroidManifest.xml` dan tambahkan:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Juga tambahkan `usesCleartextTraffic` di dalam tag `<application>`:
```xml
<application
    android:usesCleartextTraffic="true"
    ...>
```

### 6. Jalankan App Flutter

Pastikan backend sudah berjalan, lalu:

```bash
flutter run
```

---

## ✅ Fitur Aplikasi Flutter

- 📋 **Daftar Siswa** — menampilkan semua data siswa
- ➕ **Tambah Siswa** — form untuk menambahkan siswa baru
- ✏️ **Edit Siswa** — update data siswa yang sudah ada
- 🗑️ **Hapus Siswa** — hapus data dengan konfirmasi
- 🔄 **Pull to Refresh** — tarik ke bawah untuk memuat ulang

---

## 🛠️ Tech Stack

| Bagian    | Teknologi           |
|-----------|---------------------|
| Backend   | Node.js, Express.js |
| Database  | MySQL               |
| Frontend  | Flutter (Dart)      |
| HTTP Lib  | http (Flutter pkg)  |
