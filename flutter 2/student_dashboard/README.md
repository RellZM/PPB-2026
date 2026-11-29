# Student Dashboard

Praktikum Pemrograman Mobile (HOL) — aplikasi Student Dashboard dengan Flutter dan Dart.

## Tujuan

- Membuat project Flutter baru.
- Mengimplementasikan `StatefulWidget`.
- Menggunakan widget `AppBar`, `Card`, `Column`, `Row`, `GridView`, dan `NavigationBar`.
- Mengelola state dengan `setState()`.
- Membangun UI dashboard yang interaktif.

## Fitur

- **Profil mahasiswa**: `CircleAvatar`, nama, jurusan, NIM, kelas, tombol favorit (toggle).
- **Interactive Counter**: tombol `+`, `−`, dan reset. Nilai minimum 0.
- **Learning Menu** (`GridView`): Flutter, Courses, Materials, Assignments, Grades. Tiap menu membuka halaman sendiri.
- **Bottom Navigation** (`NavigationBar`): Home, Courses, Profile.

## Struktur

```
lib/main.dart          # seluruh kode aplikasi
test/widget_test.dart  # widget test counter + navigasi menu
```

| Kelas | Fungsi |
|-------|--------|
| `StudentDashboardApp` | `MaterialApp` + tema |
| `MainPage` (`StatefulWidget`) | Scaffold, tab, counter, favorit |
| `MenuPage` | Halaman detail tiap menu |
| `MenuItem` / `menus` | Data menu (judul, ikon, warna, isi) |

## Alur setState

`User tap tombol` → `onPressed()` → `setState()` ubah `_counter` / `_isFavorite` → UI di-rebuild dengan data terbaru.

## Menjalankan

```bash
flutter pub get
flutter run
```

Test:

```bash
flutter test
```

## Kustomisasi

Ganti data placeholder (`Andi Saputra`, `NIM 2024001`, `TI-2A`) di `lib/main.dart` pada profile card dan tab Profile dengan data sendiri.

## Tech Stack

Flutter (UI multiplatform) · Dart
