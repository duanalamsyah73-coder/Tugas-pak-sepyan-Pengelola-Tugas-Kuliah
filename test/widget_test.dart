import 'package:flutter_test/flutter_test.dart';
import 'package:pengelola_tugas_kuliah/main.dart';

void main() {
  testWidgets('Aplikasi Pengelola Tugas berhasil dibuka',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiTugas());

    expect(find.text('Pengelola Tugas'), findsOneWidget);
  });
}