# MarketSiswa

MarketSiswa adalah prototipe aplikasi marketplace sederhana untuk menampilkan produk dan jasa yang dibuat oleh siswa. Aplikasi Android ini dibuat dengan Kotlin dan Jetpack Compose.

## Fitur saat ini

- Menampilkan halaman beranda dengan sapaan dan daftar produk.
- Menampilkan kategori, harga, nama, dan deskripsi setiap produk.
- Memuat tiga contoh produk: brownies, kaos, dan jasa desain logo.
- Menyediakan tombol **Lihat Detail** dan tombol tambah (+) sebagai bagian dari rancangan antarmuka.

Daftar produk masih berupa data contoh lokal di `MainActivity.kt`. Tombol detail dan tombol tambah belum memiliki aksi; aplikasi belum terhubung ke backend, database, atau layanan autentikasi.

## Teknologi

- Kotlin
- Android SDK, `minSdk` 24
- Jetpack Compose dan Material 3
- Gradle Kotlin DSL

## Menjalankan aplikasi

1. Buka proyek ini di Android Studio.
2. Tunggu Gradle menyelesaikan sinkronisasi dan pastikan Android SDK yang diminta konfigurasi proyek tersedia.
3. Pilih emulator atau perangkat Android dengan API level 24 atau lebih baru.
4. Jalankan konfigurasi `app` melalui tombol **Run**.

Untuk membuat APK debug dari terminal pada Windows:

```powershell
\.\gradlew.bat assembleDebug
```

APK hasil build tersedia di `app/build/outputs/apk/debug/app-debug.apk`.

## Struktur proyek

```text
.
├── app/
│   └── src/main/
│       ├── java/com/example/marketplace/
│       │   ├── MainActivity.kt       # UI beranda dan data produk contoh
│       │   └── ui/theme/             # Warna, tipografi, dan tema Compose
│       ├── res/                      # Ikon dan resource Android
│       └── AndroidManifest.xml
├── gradle/                           # Gradle wrapper dan katalog versi
├── build.gradle.kts                  # Konfigurasi Gradle tingkat proyek
└── settings.gradle.kts
```

## Pengembangan

Implementasi utama ada di `app/src/main/java/com/example/marketplace/MainActivity.kt`. Data contoh disimpan dalam `dummyProducts`, sedangkan komponen `TopHeader`, `WelcomeSection`, dan `ProductItem` menyusun tampilan beranda.
