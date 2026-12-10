// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Barang Hilang & Ditemukan Kampus';

  @override
  String get reportItem => 'Laporkan Barang';

  @override
  String get delete => 'Hapus';

  @override
  String get itemName => 'Nama Barang';

  @override
  String get description => 'Deskripsi';

  @override
  String get itemStatus => 'Status Barang';

  @override
  String get lost => 'Hilang';

  @override
  String get found => 'Ditemukan';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterItemName => 'Masukkan nama barang';

  @override
  String get enterDescription => 'Masukkan deskripsi / ciri-ciri barang';

  @override
  String get welcome => 'Selamat Datang di Lost & Found Kampus';

  @override
  String get splashSubtitle =>
      'Laporkan dan lacak barang hilang atau ditemukan di kampus.';

  @override
  String get enterService => 'Masuk ke Layanan Lost & Found';

  @override
  String get home => 'Barang';

  @override
  String get summary => 'Rekap';

  @override
  String get summaryAndSettings => 'Rekapitulasi & Pengaturan';

  @override
  String get itemDetail => 'Detail Barang';

  @override
  String get getLocation => 'Ambil Lokasi Saat Ini';

  @override
  String get locationNotSet => 'Lokasi belum diambil';

  @override
  String get locationFallback =>
      'Izin ditolak / tidak tersedia, memakai koordinat kampus (fallback)';

  @override
  String get latitude => 'Lintang';

  @override
  String get longitude => 'Bujur';

  @override
  String get submit => 'Kirim Laporan';

  @override
  String get fieldRequired => 'Kolom ini tidak boleh kosong';

  @override
  String get locationRequired => 'Ambil titik koordinat lokasi terlebih dahulu';

  @override
  String get reportSuccess => 'Laporan berhasil dikirim';

  @override
  String reportFailed(String error) {
    return 'Gagal mengirim laporan: $error';
  }

  @override
  String get deleteSuccess => 'Barang dihapus';

  @override
  String deleteFailed(String error) {
    return 'Gagal menghapus barang: $error';
  }

  @override
  String deleteConfirm(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get markAsFound => 'Tandai Ditemukan';

  @override
  String get markAsLost => 'Tandai Hilang';

  @override
  String statusChanged(String status) {
    return 'Status diubah menjadi $status';
  }

  @override
  String get noItems => 'Belum ada barang';

  @override
  String loadFailed(String error) {
    return 'Gagal memuat data: $error';
  }

  @override
  String get retry => 'Coba Lagi';

  @override
  String get totalItems => 'Total Barang';

  @override
  String get language => 'Bahasa';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get name => 'Nama';

  @override
  String get studentId => 'NIM';

  @override
  String get nimCategory => 'Kategori NIM';

  @override
  String get even => 'Genap';

  @override
  String get className => 'Kelas';

  @override
  String get package => 'Paket Soal';

  @override
  String get refreshFromApi => 'Reset & muat ulang dari API';

  @override
  String get itemId => 'ID';
}
