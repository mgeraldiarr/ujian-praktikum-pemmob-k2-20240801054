/// Identitas mahasiswa & konfigurasi aplikasi.
///
/// TODO: isi [studentName] dan [studentClass] dengan data asli.
class AppConstants {
  AppConstants._();

  static const String studentName = 'Muhammad Geraldi Arisyi';
  static const String studentNim = '20240801054';
  static const String studentClass = 'Kelas KH002';
  static const String nimCategory = 'Genap';
  static const String packageName = 'Paket 3 (Set B)';

  /// 3 digit terakhir NIM.
  static String get nimShort => studentNim.substring(studentNim.length - 3);

  /// Format judul AppBar NIM Genap: '[Judul] (#054)'.
  static String appBarTitle(String title) => '$title (#$nimShort)';

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String storageFileName = 'lost_items.json';

  /// Koordinat fallback kampus jika izin lokasi ditolak / emulator.
  static const double campusLatitude = -6.1754;
  static const double campusLongitude = 106.8272;
}
