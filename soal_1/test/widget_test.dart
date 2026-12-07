import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soal_1/main.dart';

void main() {
  testWidgets('Warung Mang Ujang menu, cart, and payment flow renders', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WarungMangUjangApp());

    expect(find.text('Warung\nMang Ujang'), findsOneWidget);
    expect(find.text('Bakso Urat'), findsOneWidget);

    await tester.tap(find.text('Pesan Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan'), findsOneWidget);
    expect(find.text('Bayar Sekarang'), findsOneWidget);

    await tester.tap(find.text('Bayar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Pembayaran'), findsOneWidget);
    expect(find.text('Berhasil'), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
  });
}
