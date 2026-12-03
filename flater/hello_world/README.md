# hello_world

Aplikasi Flutter sederhana yang menampilkan teks "Hello, World!" di tengah layar.

## Fitur

- Satu layar `Scaffold` dengan teks `Hello, World!` di tengah.

## Teknologi

- Flutter (Dart SDK `^3.14.0`)
- [`material_ui`](https://pub.dev/packages/material_ui) `^1.1.0`
- `cupertino_icons` `^1.0.8`
- `flutter_lints` `^6.0.0` (dev)

## Struktur Project

```
hello_world/
├── lib/main.dart      # entry point aplikasi
├── android/           # project Android
├── test/              # folder test (masih kosong)
└── pubspec.yaml       # dependency & konfigurasi
```

## Cara Menjalankan

Prasyarat: [Flutter SDK](https://docs.flutter.dev/get-started/install) terpasang, plus emulator atau perangkat Android.

```bash
flutter pub get
flutter run
```

## Build APK

```bash
flutter build apk
```

## Referensi

- [Dokumentasi Flutter](https://docs.flutter.dev/)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
