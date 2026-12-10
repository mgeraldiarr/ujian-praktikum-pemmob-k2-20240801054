import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';

import '../constants.dart';
import '../models/lost_item.dart';

/// Penyimpanan data barang.
abstract class StorageService {
  Future<List<LostItem>> load();
  Future<void> save(List<LostItem> items);
}

/// Penyimpanan persisten ke file lokal `lost_items.json` (path_provider).
///
/// Di web (tanpa file system) otomatis memakai penyimpanan memori.
class LocalJsonStorage implements StorageService {
  final MemoryStorage _webFallback = MemoryStorage();

  @override
  Future<List<LostItem>> load() =>
      kIsWeb ? _webFallback.load() : _loadFile();

  @override
  Future<void> save(List<LostItem> items) =>
      kIsWeb ? _webFallback.save(items) : _saveFile(items);

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/${AppConstants.storageFileName}');
  }

  Future<List<LostItem>> _loadFile() async {
    final file = await _file();
    if (!await file.exists()) return [];
    final content = await file.readAsString();
    if (content.trim().isEmpty) return [];
    final data = jsonDecode(content) as List<dynamic>;
    return data
        .map((e) => LostItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveFile(List<LostItem> items) async {
    final file = await _file();
    final json = const JsonEncoder.withIndent('  ')
        .convert(items.map((e) => e.toJson()).toList());
    await file.writeAsString(json);
  }
}

/// Penyimpanan di memori (untuk pengujian).
class MemoryStorage implements StorageService {
  MemoryStorage([List<LostItem>? initial]) : _items = [...?initial];
  List<LostItem> _items;

  @override
  Future<List<LostItem>> load() async => [..._items];

  @override
  Future<void> save(List<LostItem> items) async => _items = [...items];
}
