import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cpns_flutter/data/app_database.dart';
import 'package:cpns_flutter/main.dart';

void main() {
  setUpAll(() {
    AppDatabase.forceNoIsolate = true;
  });

  Future<void> warmUp(WidgetTester tester) async {
    // Buka & seed DB di zona async nyata; hasilnya di-cache singleton.
    // Setelah ini query berikutnya selesai via microtask sehingga aman
    // di fake-async zone test. Pakai in-memory supaya tidak mengunci
    // file DB yang dipakai test lain yang jalan paralel.
    AppDatabase.pathOverride = ':memory:';
    await tester.runAsync(() => AppDatabase.instance.stats());
    AppDatabase.pathOverride = null;
  }

  testWidgets('Home menampilkan judul, kategori, dan progres', (tester) async {
    await warmUp(tester);
    await tester.pumpWidget(const CpnsApp());

    // Loading cepat; pump bertahap sampai data tampil.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.text('TIU').evaluate().isNotEmpty) break;
    }

    expect(find.text('Halo, Pejuang CPNS 👋'), findsOneWidget);
    expect(find.text('TIU'), findsOneWidget);
    expect(find.text('TWK'), findsOneWidget);
    expect(find.text('TKP'), findsOneWidget);

    // Menu progres ada di bawah viewport — scroll dulu.
    await tester.scrollUntilVisible(
      find.text('Progres Belajar'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Progres Belajar'), findsOneWidget);
  });

  testWidgets('Ketuk kategori membuka layar latihan', (tester) async {
    await warmUp(tester);
    await tester.pumpWidget(const CpnsApp());
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.text('TIU').evaluate().isNotEmpty) break;
    }

    await tester.tap(find.text('TIU'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Latihan TIU'), findsOneWidget);
    expect(find.textContaining('Soal 1/'), findsOneWidget);
  });
}
