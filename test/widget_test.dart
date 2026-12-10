// Tahap 3: Widget Test Antarmuka (judul AppBar #054 & tombol ubah status)
import 'package:campus_lost_and_found/app_controller.dart';
import 'package:campus_lost_and_found/main.dart';
import 'package:campus_lost_and_found/models/lost_item.dart';
import 'package:campus_lost_and_found/services/api_service.dart';
import 'package:campus_lost_and_found/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late AppController controller;

  setUp(() async {
    controller = AppController(
      api: ApiService(
          client: MockClient((_) async => http.Response('{}', 200))),
      storage: MemoryStorage(const [
        LostItem(
          id: 1,
          itemName: 'Kartu Tanda Mahasiswa',
          description: 'KTM warna biru, hilang di kantin.',
        ),
        LostItem(
          id: 2,
          itemName: 'Tumbler Hitam',
          description: 'Tumbler di perpustakaan.',
          isFound: true,
        ),
      ]),
    );
    await controller.init();
  });

  Future<void> pumpMain(WidgetTester tester) async {
    await tester.pumpWidget(
        LostFoundApp(controller: controller, initialRoute: AppRoutes.main));
    await tester.pumpAndSettle();
  }

  testWidgets('Judul AppBar memuat format #054 (NIM Genap: di akhir)',
      (tester) async {
    await pumpMain(tester);

    final appBarTitle = find.descendant(
      of: find.byType(AppBar),
      matching: find.textContaining('#054'),
    );
    expect(appBarTitle, findsOneWidget);
    expect(find.text('Campus Lost & Found (#054)'), findsOneWidget);
  });

  testWidgets('Halaman utama menampilkan ListView Card & tombol Report Item',
      (tester) async {
    await pumpMain(tester);

    expect(find.byType(ListView), findsWidgets);
    expect(find.byType(Card), findsNWidgets(2));
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byKey(const Key('reportItemFab')), findsOneWidget);
  });

  testWidgets('Tombol ubah status mengubah Lost -> Found -> Lost',
      (tester) async {
    await pumpMain(tester);

    await tester.tap(find.text('Kartu Tanda Mahasiswa'));
    await tester.pumpAndSettle();

    // Halaman detail: judul AppBar juga memuat #054
    expect(find.text('Item Detail (#054)'), findsOneWidget);
    final toggle = find.byKey(const Key('toggleStatusButton'));
    expect(toggle, findsOneWidget);
    expect(find.text('Mark as Found'), findsOneWidget);

    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();

    expect(controller.findById(1)!.isFound, isTrue);
    expect(find.text('Mark as Lost'), findsOneWidget);
    expect(find.text('Status changed to Found'), findsOneWidget);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(controller.findById(1)!.isFound, isFalse);
    expect(find.text('Mark as Found'), findsOneWidget);
  });

  testWidgets('Ganti bahasa ke Indonesia mengubah judul AppBar',
      (tester) async {
    await pumpMain(tester);

    controller.setLocale(const Locale('id'));
    await tester.pumpAndSettle();

    expect(
        find.text('Barang Hilang & Ditemukan Kampus (#054)'), findsOneWidget);
  });
}
