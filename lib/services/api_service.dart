import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/lost_item.dart';

/// Integrasi REST API jsonplaceholder (endpoint `/comments`).
class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _timeout = Duration(seconds: 15);
  static const _headers = {'Content-Type': 'application/json; charset=UTF-8'};

  /// GET 5 laporan awal.
  Future<List<LostItem>> fetchItems() async {
    final res = await _client
        .get(Uri.parse('${AppConstants.baseUrl}/comments?_limit=5'))
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('GET ${res.statusCode}');
    }
    final data = jsonDecode(res.body) as List<dynamic>;
    return data
        .map((e) => LostItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// POST laporan baru. Mengembalikan item dari respons server.
  Future<LostItem> createItem(LostItem item) async {
    final res = await _client
        .post(
          Uri.parse('${AppConstants.baseUrl}/comments'),
          headers: _headers,
          body: jsonEncode(item.toApiJson()),
        )
        .timeout(_timeout);
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception('POST ${res.statusCode}');
    }
    return LostItem.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  /// DELETE laporan berdasarkan ID.
  Future<void> deleteItem(int id) async {
    final res = await _client
        .delete(Uri.parse('${AppConstants.baseUrl}/comments/$id'))
        .timeout(_timeout);
    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception('DELETE ${res.statusCode}');
    }
  }
}
