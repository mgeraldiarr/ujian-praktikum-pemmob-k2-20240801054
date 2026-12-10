# Campus Lost & Found (#054)

Ujian Praktikum Pemrograman Mobile (Flutter) — Kelas Kedua, **Paket 3 (Set B): Barang Hilang & Ditemukan Kampus**.

## Identitas Mahasiswa

| Keterangan    | Data                     |
| ------------- | ------------------------ |
| Nama Lengkap  | Muhammad Geraldi Arisyi  |
| NIM           | 20240801054              |
| Kategori NIM  | Genap (digit akhir 4)    |
| Kelas         | KH002                    |
| Paket Soal    | Paket 3 (Set B) — Campus Lost & Found |

## Penerapan Aturan NIM Genap

| Aspek                | Implementasi |
| -------------------- | ------------ |
| Judul AppBar         | `[Judul] (#054)`, contoh `Campus Lost & Found (#054)` |
| Layout data          | `ListView` berisi `Card` ber-border |
| Navigasi utama       | `BottomNavigationBar` (Barang, Laporkan Barang, Rekap) + Named Routes (`/`, `/main`, `/detail`) |
| Tema                 | `Colors.deepPurple`, switch Light/Dark Mode di AppBar |
| Bahasa default       | Inggris (`en`), bisa diganti ke Indonesia (`id`) |
| Data uji POST        | NIM `20240801054` dicantumkan di kolom **deskripsi** (otomatis ditambahkan bila belum ada) |

## Fitur

1. **Splash / Onboarding** — identitas NIM dan tombol masuk ke layanan Lost & Found.
2. **Daftar Barang** — ListView Card, status Hilang/Ditemukan, tombol hapus (HTTP DELETE), pull-to-refresh.
3. **Buat Laporan Barang** — input nama barang, deskripsi ciri-ciri, tombol ambil koordinat LBS, validasi input tidak boleh kosong, kirim dengan HTTP POST.
4. **Detail Barang** — detail ciri barang, koordinat lokasi terakhir, tombol ubah status Hilang / Ditemukan.
5. **Rekapitulasi & Pengaturan** — jumlah Hilang vs Ditemukan, pengubah bahasa ID/EN, Dark Mode, profil mahasiswa.

- **REST API** (`jsonplaceholder.typicode.com/comments`): GET 5 data awal (`name` → `itemName`, `body` → `description`, `isFound = false`, koordinat `0.0, 0.0`), POST, DELETE.
- **Database Local JSON**: semua data disimpan ke `lost_items.json` melalui `path_provider`. Saat aplikasi dibuka, data tersimpan dimuat lebih dulu. Jika masih kosong, aplikasi mengambil 5 data dari API lalu menyimpannya. Perubahan status, tambah data, dan hapus data ikut tersimpan.
- **LBS**: `geolocator`, dengan fallback koordinat kampus `(-6.1754, 106.8272)` bila izin ditolak atau GPS tidak tersedia.
- **i18n**: `lib/l10n/app_en.arb` dan `lib/l10n/app_id.arb` dengan generated localization class (`flutter gen-l10n`).
- **UX**: indikator loading (API, database, lokasi, submit, hapus), SnackBar notifikasi, dialog konfirmasi hapus.

## Struktur Proyek

```
lib/
├── main.dart                 # MaterialApp, tema, locale, named routes
├── app_controller.dart       # State (tema, bahasa, data) + sinkronisasi API/storage
├── constants.dart            # Identitas mahasiswa, URL API, koordinat fallback
├── theme.dart                # ThemeData ungu (light & dark)
├── models/lost_item.dart     # Model LostItem + LostItemStats (filter & hitung status)
├── services/
│   ├── api_service.dart      # GET / POST / DELETE
│   ├── storage_service.dart  # lost_items.json (path_provider)
│   └── location_service.dart # geolocator + fallback
├── pages/                    # splash, main_shell, home, report, detail, summary
├── widgets/common.dart       # AppBar (#054) + switch dark mode, StatusChip, SnackBar
└── l10n/                     # app_en.arb, app_id.arb
test/
├── lost_item_model_test.dart   # Tahap 1: LostItem.fromJson
├── lost_item_status_test.dart  # Tahap 2: filter & hitung Hilang vs Ditemukan
└── widget_test.dart            # Tahap 3: judul AppBar #054 & tombol ubah status
```

## Screenshot

| Halaman | Light / EN | Light / ID | Dark / ID |
| ------- | ---------- | ---------- | --------- |
| 1. Splash | ![](screenshots/1_splash_light_en.png) | ![](screenshots/1_splash_light_id.png) | — |
| 2. Daftar Barang | ![](screenshots/2_home_light_en.png) | ![](screenshots/2_home_light_id.png) | ![](screenshots/2_home_dark_id.png) |
| 3. Buat Laporan | ![](screenshots/3_report_light_en.png) | ![](screenshots/3_report_light_id.png) | ![](screenshots/3_report_dark_id.png) |
| 4. Detail Barang | ![](screenshots/4_detail_light_en.png) | — | ![](screenshots/4_detail_dark_id.png) |
| 5. Rekap & Pengaturan | ![](screenshots/5_summary_light_en.png) | ![](screenshots/5_summary_light_id.png) | ![](screenshots/5_summary_dark_id.png) |

## Testing (`flutter test`)

![flutter test](screenshots/flutter_test.png)

```
00:00 +5: LostItem.fromJson dari endpoint /comments ...
00:00 +14: AppController (sinkronisasi & rekap) deleteItem (DELETE) menghapus berdasarkan ID
00:02 +15: widget_test.dart: Judul AppBar memuat format #054 (NIM Genap: di akhir)
00:04 +16: widget_test.dart: Halaman utama menampilkan ListView Card & tombol Report Item
00:05 +17: widget_test.dart: Tombol ubah status mengubah Lost -> Found -> Lost
00:06 +18: widget_test.dart: Ganti bahasa ke Indonesia mengubah judul AppBar
00:07 +19: All tests passed!
```

## Build APK

```bash
flutter build apk --release
```

![flutter build apk](screenshots/flutter_build_apk.png)

File hasil build: [`release/app-release.apk`](release/app-release.apk). File yang sama juga diunggah ke GitHub Releases.

## Menjalankan

```bash
flutter pub get
flutter run
```
