import 'package:adifolio/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Menampilkan Hello World', (tester) async {
    await tester.pumpWidget(const MainApp());
    expect(find.text('Hello World!'), findsOneWidget);
  });
}
