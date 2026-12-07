import 'package:flutter_test/flutter_test.dart';
import 'package:soal_2/main.dart';

void main() {
  testWidgets('LMS Kampus offline, saved courses, and empty state work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LmsKampusApp());

    expect(find.text('LMS Kampus'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsOneWidget);

    await tester.tap(find.text('Tersimpan (2)'));
    await tester.pumpAndSettle();

    expect(find.text('Kelas Tersimpan'), findsOneWidget);
    expect(find.text('2 kelas'), findsOneWidget);
    expect(find.text('Basis Data'), findsOneWidget);

    await tester.tap(find.text('Hapus').first);
    await tester.pumpAndSettle();

    expect(find.text('1 kelas'), findsOneWidget);
    expect(find.text('Disimpan di perangkat'), findsOneWidget);

    await tester.tap(find.text('Hapus').first);
    await tester.pumpAndSettle();

    expect(find.text('0 kelas'), findsOneWidget);
    expect(find.text('Belum ada kelas tersimpan'), findsOneWidget);
  });
}
