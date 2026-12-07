import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soal_3/main.dart';

void main() {
  testWidgets('Seminar Kampus 4-step registration flow renders', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SeminarKampusApp());

    expect(find.text('Seminar Kampus'), findsOneWidget);
    expect(find.text('Seminar AI untuk Pemula'), findsOneWidget);

    await tester.tap(find.text('Seminar AI untuk Pemula'));
    await tester.pumpAndSettle();

    expect(find.text('Langkah 1 dari 2'), findsOneWidget);
    expect(find.text('Tiket Reguler'), findsOneWidget);

    await tester.tap(find.text('Lanjut →'));
    await tester.pumpAndSettle();

    expect(find.text('Langkah 2 dari 2'), findsOneWidget);
    expect(find.text('Ringkasan Pendaftaran'), findsOneWidget);

    await tester.tap(find.text('Daftar →'));
    await tester.pumpAndSettle();

    expect(find.text('Pendaftaran Berhasil'), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsWidgets);
  });
}
