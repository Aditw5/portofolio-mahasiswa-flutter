import 'package:adifolio/screens/home.dart';
import 'package:adifolio/screens/projects.dart';
import 'package:adifolio/screens/profile.dart';
import 'package:adifolio/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final size in [
    const Size(320, 568),
    const Size(412, 915),
    const Size(844, 390),
    const Size(1366, 768),
  ]) {
    testWidgets('Tata letak $size dan filter proyek', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      Future<void> show(Widget screen) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: portfolioTheme,
            home: Scaffold(body: SafeArea(child: screen)),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      await show(const HomeScreen());
      expect(find.text('Adi Tiya Wiranda'), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, -480));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await show(const ProfileScreen());
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await show(const ProjectsScreen());
      expect(find.byType(ListView), findsOneWidget);
      await tester.tap(find.byTooltip('Galeri'));
      await tester.pumpAndSettle();
      expect(find.byType(GridView), findsOneWidget);
      await tester.drag(find.byType(GridView), const Offset(0, -320));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.widgetWithText(ChoiceChip, 'Mobile'));
      await tester.pumpAndSettle();
      expect(find.text('ULAB Mobile'), findsOneWidget);
      expect(find.text('U-Lab UMRO'), findsNothing);
      await tester.tap(find.byTooltip('Daftar'));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
