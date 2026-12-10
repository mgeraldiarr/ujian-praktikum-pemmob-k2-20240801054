/// Model data laporan barang hilang / ditemukan di kampus.
class LostItem {
  final int id;
  final String itemName;
  final String description;
  final bool isFound;
  final double latitude;
  final double longitude;

  const LostItem({
    required this.id,
    required this.itemName,
    required this.description,
    this.isFound = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  /// Membuat objek dari JSON.
  ///
  /// Mendukung dua format:
  /// - Respons API `/comments` (field `name` & `body`), status default
  ///   Hilang (`isFound = false`) dan koordinat default (0.0, 0.0).
  /// - Data tersimpan lokal di `lost_items.json` (field `itemName` & `description`).
  factory LostItem.fromJson(Map<String, dynamic> json) {
    return LostItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      itemName: (json['itemName'] ?? json['name'] ?? '') as String,
      description: (json['description'] ?? json['body'] ?? '') as String,
      isFound: (json['isFound'] as bool?) ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  /// JSON untuk penyimpanan lokal.
  Map<String, dynamic> toJson() => {
        'id': id,
        'itemName': itemName,
        'description': description,
        'isFound': isFound,
        'latitude': latitude,
        'longitude': longitude,
      };

  /// JSON body untuk HTTP POST ke endpoint `/comments`.
  Map<String, dynamic> toApiJson({int postId = 1}) => {
        'name': itemName,
        'body': description,
        'isFound': isFound,
        'latitude': latitude,
        'longitude': longitude,
        'postId': postId,
      };

  LostItem copyWith({
    int? id,
    String? itemName,
    String? description,
    bool? isFound,
    double? latitude,
    double? longitude,
  }) {
    return LostItem(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      isFound: isFound ?? this.isFound,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  /// Mengubah status Hilang <-> Ditemukan.
  LostItem toggleStatus() => copyWith(isFound: !isFound);
}

/// Logika filter & rekap status barang.
class LostItemStats {
  LostItemStats._();

  static List<LostItem> lostItems(List<LostItem> items) =>
      items.where((e) => !e.isFound).toList();

  static List<LostItem> foundItems(List<LostItem> items) =>
      items.where((e) => e.isFound).toList();

  static int countLost(List<LostItem> items) => lostItems(items).length;

  static int countFound(List<LostItem> items) => foundItems(items).length;
}
