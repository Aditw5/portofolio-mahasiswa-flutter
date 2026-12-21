import 'package:adifolio/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Beranda menampilkan identitas pemilik portofolio', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const AdiFolio());
    await tester.pumpAndSettle();
    expect(find.text('Adi Tiya Wiranda'), findsOneWidget);
  });
}
