import 'package:flutter/material.dart';

import 'constants.dart';
import 'models/lost_item.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

/// State aplikasi: tema, bahasa, dan daftar barang (tersinkron ke storage).
class AppController extends ChangeNotifier {
  AppController({
    required this.api,
    required this.storage,
    Locale initialLocale = const Locale('en'), // NIM Genap: default Inggris
  }) : _locale = initialLocale;

  final ApiService api;
  final StorageService storage;

  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale;
  List<LostItem> _items = [];
  bool _isLoading = false;
  String? _error;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;
  Locale get locale => _locale;
  List<LostItem> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get lostCount => LostItemStats.countLost(_items);
  int get foundCount => LostItemStats.countFound(_items);

  void toggleTheme() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setLocale(Locale locale) {
    _locale = locale;
    notifyListeners();
  }

  LostItem? findById(int id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  /// Sinkronisasi awal: muat data tersimpan; jika kosong ambil 5 data API lalu simpan.
  Future<void> init() async {
    await _run(() async {
      final saved = await _safeLoad();
      if (saved.isNotEmpty) {
        _items = saved;
      } else {
        _items = await api.fetchItems();
        await _safeSave();
      }
    });
  }

  /// Storage gagal (mis. plugin belum terdaftar) tidak boleh menghentikan aplikasi.
  Future<List<LostItem>> _safeLoad() async {
    try {
      return await storage.load();
    } catch (e) {
      debugPrint('Storage load gagal: $e');
      return [];
    }
  }

  Future<void> _safeSave() async {
    try {
      await storage.save(_items);
    } catch (e) {
      debugPrint('Storage save gagal: $e');
    }
  }

  /// Hapus data lokal lalu ambil ulang dari API.
  Future<void> reloadFromApi() async {
    await _run(() async {
      _items = await api.fetchItems();
      await _safeSave();
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// POST laporan baru. NIM otomatis dicantumkan pada deskripsi (aturan NIM Genap).
  Future<LostItem> addItem({
    required String itemName,
    required String description,
    required double latitude,
    required double longitude,
  }) async {
    final desc = description.contains(AppConstants.studentNim)
        ? description
        : '$description (NIM: ${AppConstants.studentNim})';
    final draft = LostItem(
      id: 0,
      itemName: itemName,
      description: desc,
      isFound: false,
      latitude: latitude,
      longitude: longitude,
    );
    final created = await api.createItem(draft);

    // jsonplaceholder selalu mengembalikan id yang sama (501), jadi buat id unik lokal.
    final maxId = _items.fold<int>(0, (m, e) => e.id > m ? e.id : m);
    final newId = created.id > maxId ? created.id : maxId + 1;
    final item = draft.copyWith(id: newId);

    _items = [item, ..._items];
    await _safeSave();
    notifyListeners();
    return item;
  }

  /// DELETE berdasarkan ID lalu hapus dari storage.
  Future<void> deleteItem(int id) async {
    await api.deleteItem(id);
    _items = _items.where((e) => e.id != id).toList();
    await _safeSave();
    notifyListeners();
  }

  /// Ubah status Hilang <-> Ditemukan lalu simpan.
  Future<void> toggleStatus(int id) async {
    _items = _items.map((e) => e.id == id ? e.toggleStatus() : e).toList();
    notifyListeners();
    await _safeSave();
  }
}

/// Menyediakan [AppController] ke seluruh widget tree.
class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
