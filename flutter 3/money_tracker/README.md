# Money Tracker — Modul 2: Dashboard UI

Tugas praktikum Flutter: membuat halaman **Dashboard** aplikasi Money Tracker yang menampilkan saldo, pemasukan, pengeluaran, dan daftar transaksi terbaru.

## Tujuan

- Membangun halaman Dashboard aplikasi Money Tracker.
- Menampilkan saldo, pemasukan, dan pengeluaran.
- Menampilkan daftar transaksi terbaru.
- Menggunakan widget layout Flutter (`Scaffold`, `Column`, `Row`, `Card`, dll).

## Fitur

| Bagian | Keterangan |
|---|---|
| AppBar | Judul "Money Tracker", tombol menu, dan ikon notifikasi |
| Header | Sapaan "Halo, Fajar!" dan kartu **Saldo Saat Ini** (Rp 1.800.000) |
| Ringkasan | Dua kartu berdampingan: **Pemasukan** (Rp 2.500.000) dan **Pengeluaran** (Rp 700.000) |
| Transaksi Terbaru | Daftar transaksi dengan `ListTile`: Belanja Bulanan, Makan Siang, Freelance |
| FloatingActionButton | Tombol (+) untuk menuju halaman tambah transaksi (dibuat pada modul berikutnya) |
| Bottom Navigation | Menu Beranda, Analitik, Transaksi, Profil |

## Widget Tree

```
Scaffold
├── AppBar
├── Body (ListView)
│   ├── Header + Card (Saldo)
│   ├── Row
│   │   ├── Card (Pemasukan)
│   │   └── Card (Pengeluaran)
│   ├── Text (Transaksi Terbaru)
│   └── Card → ListTile (Daftar Transaksi)
├── FloatingActionButton
└── BottomAppBar (navigasi)
```

## Struktur Folder

```
lib/
├── main.dart              # Entry point, MaterialApp + tema
└── pages/
    └── home_page.dart     # Halaman Dashboard
test/
└── widget_test.dart       # Test format rupiah & tampilan dashboard
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

Menjalankan test:

```bash
flutter test
```

## Catatan

Data saldo dan transaksi masih berupa data dummy. Tombol (+) dan menu navigasi belum berpindah halaman; akan dikerjakan pada modul berikutnya.
