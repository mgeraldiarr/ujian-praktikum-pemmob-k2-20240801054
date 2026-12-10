// Tahap 2: Unit Test Filter Status Barang (Hilang vs Ditemukan)
import 'dart:convert';

import 'package:campus_lost_and_found/app_controller.dart';
import 'package:campus_lost_and_found/models/lost_item.dart';
import 'package:campus_lost_and_found/services/api_service.dart';
import 'package:campus_lost_and_found/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const items = [
    LostItem(id: 1, itemName: 'KTM', description: 'a', isFound: false),
    LostItem(id: 2, itemName: 'Tumbler', description: 'b', isFound: true),
    LostItem(id: 3, itemName: 'Flashdisk', description: 'c', isFound: false),
    LostItem(id: 4, itemName: 'Kunci Motor', description: 'd', isFound: true),
    LostItem(id: 5, itemName: 'Payung', description: 'e', isFound: false),
  ];

  group('LostItemStats', () {
    test('memisahkan barang Hilang (isFound == false)', () {
      final lost = LostItemStats.lostItems(items);
      expect(lost.map((e) => e.itemName), ['KTM', 'Flashdisk', 'Payung']);
      expect(lost.every((e) => e.isFound == false), isTrue);
    });

    test('memisahkan barang Ditemukan (isFound == true)', () {
      final found = LostItemStats.foundItems(items);
      expect(found.map((e) => e.itemName), ['Tumbler', 'Kunci Motor']);
      expect(found.every((e) => e.isFound == true), isTrue);
    });

    test('menghitung jumlah Hilang vs Ditemukan', () {
      expect(LostItemStats.countLost(items), 3);
      expect(LostItemStats.countFound(items), 2);
      expect(LostItemStats.countLost(items) + LostItemStats.countFound(items),
          items.length);
    });

    test('list kosong menghasilkan 0', () {
      expect(LostItemStats.countLost(const []), 0);
      expect(LostItemStats.countFound(const []), 0);
    });

    test('toggleStatus mengubah Hilang -> Ditemukan -> Hilang', () {
      const item = LostItem(id: 1, itemName: 'KTM', description: 'a');
      final found = item.toggleStatus();
      expect(found.isFound, isTrue);
      expect(found.toggleStatus().isFound, isFalse);
      expect(item.isFound, isFalse, reason: 'objek asli tidak berubah');
    });
  });

  group('AppController (sinkronisasi & rekap)', () {
    final apiResponse = jsonEncode(List.generate(
      5,
      (i) => {'postId': 1, 'id': i + 1, 'name': 'Name $i', 'body': 'Body $i'},
    ));

    MockClient mockClient() => MockClient((req) async {
          if (req.method == 'GET') return http.Response(apiResponse, 200);
          if (req.method == 'POST') {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(jsonEncode({...body, 'id': 501}), 201);
          }
          return http.Response('{}', 200); // DELETE
        });

    test('storage kosong -> ambil 5 data API lalu simpan', () async {
      final storage = MemoryStorage();
      final c = AppController(
          api: ApiService(client: mockClient()), storage: storage);

      await c.init();

      expect(c.items, hasLength(5));
      expect(c.lostCount, 5);
      expect(c.foundCount, 0);
      expect(await storage.load(), hasLength(5));
    });

    test('storage berisi data -> tidak memanggil API', () async {
      var apiCalled = false;
      final client = MockClient((_) async {
        apiCalled = true;
        return http.Response('[]', 200);
      });
      final c = AppController(
        api: ApiService(client: client),
        storage: MemoryStorage(items),
      );

      await c.init();

      expect(apiCalled, isFalse);
      expect(c.items, hasLength(5));
    });

    test('toggleStatus memperbarui hitungan dan tersimpan', () async {
      final storage = MemoryStorage(items);
      final c = AppController(
          api: ApiService(client: mockClient()), storage: storage);
      await c.init();

      await c.toggleStatus(1); // KTM: Hilang -> Ditemukan

      expect(c.lostCount, 2);
      expect(c.foundCount, 3);
      expect((await storage.load()).firstWhere((e) => e.id == 1).isFound,
          isTrue);
    });

    test('addItem (POST) mencantumkan NIM di deskripsi & id unik', () async {
      final c = AppController(
          api: ApiService(client: mockClient()),
          storage: MemoryStorage(items));
      await c.init();

      final added = await c.addItem(
        itemName: 'Flashdisk Kingston 32GB',
        description: 'Tertinggal di Lab Komputer 3.',
        latitude: -6.1754,
        longitude: 106.8272,
      );

      expect(added.description, contains('20240801054'));
      expect(added.id, 501);
      expect(c.items.first.itemName, 'Flashdisk Kingston 32GB');
      expect(c.lostCount, 4);
    });

    test('deleteItem (DELETE) menghapus berdasarkan ID', () async {
      final c = AppController(
          api: ApiService(client: mockClient()),
          storage: MemoryStorage(items));
      await c.init();

      await c.deleteItem(2);

      expect(c.items.map((e) => e.id), [1, 3, 4, 5]);
      expect(c.foundCount, 1);
    });
  });
}
