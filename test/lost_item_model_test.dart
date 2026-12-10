// Tahap 1: Unit Test Model (LostItem.fromJson)
import 'package:campus_lost_and_found/models/lost_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LostItem.fromJson dari endpoint /comments', () {
    // Contoh data asli dari https://jsonplaceholder.typicode.com/comments?_limit=5
    final apiJson = <String, dynamic>{
      'postId': 1,
      'id': 1,
      'name': 'id labore ex et quam laborum',
      'email': 'Eliseo@gardner.biz',
      'body': 'laudantium enim quasi est quidem magnam voluptate ipsam eos',
    };

    test('field name -> itemName dan body -> description', () {
      final item = LostItem.fromJson(apiJson);

      expect(item.id, 1);
      expect(item.itemName, 'id labore ex et quam laborum');
      expect(item.description,
          'laudantium enim quasi est quidem magnam voluptate ipsam eos');
    });

    test('nilai default: isFound = false (Hilang), koordinat (0.0, 0.0)', () {
      final item = LostItem.fromJson(apiJson);

      expect(item.isFound, isFalse);
      expect(item.latitude, 0.0);
      expect(item.longitude, 0.0);
    });

    test('mengonversi list JSON (5 data) menjadi list LostItem', () {
      final list = List.generate(
        5,
        (i) => {'id': i + 1, 'name': 'Item ${i + 1}', 'body': 'Body ${i + 1}'},
      );
      final items = list.map(LostItem.fromJson).toList();

      expect(items, hasLength(5));
      expect(items.map((e) => e.id), [1, 2, 3, 4, 5]);
      expect(items.every((e) => !e.isFound), isTrue);
    });
  });

  group('LostItem.toJson / toApiJson', () {
    const item = LostItem(
      id: 7,
      itemName: 'Flashdisk Kingston 32GB',
      description: 'Tertinggal di ruang Lab Komputer 3. (NIM: 20240801054)',
      isFound: true,
      latitude: -6.1754,
      longitude: 106.8272,
    );

    test('toJson -> fromJson menghasilkan data yang sama (penyimpanan lokal)', () {
      final restored = LostItem.fromJson(item.toJson());

      expect(restored.id, item.id);
      expect(restored.itemName, item.itemName);
      expect(restored.description, item.description);
      expect(restored.isFound, isTrue);
      expect(restored.latitude, -6.1754);
      expect(restored.longitude, 106.8272);
    });

    test('toApiJson memakai struktur body POST /comments', () {
      final json = item.toApiJson();

      expect(json['name'], 'Flashdisk Kingston 32GB');
      expect(json['body'], contains('20240801054'));
      expect(json['isFound'], isTrue);
      expect(json['latitude'], -6.1754);
      expect(json['longitude'], 106.8272);
      expect(json['postId'], 1);
    });
  });
}
