import 'package:adifolio/main.dart';
import 'package:adifolio/screens/detail.dart';
import 'package:adifolio/screens/projects.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final size in [
    const Size(320, 568),
    const Size(844, 390),
    const Size(1366, 768),
  ]) {
    testWidgets('Navigasi dan penyimpanan favorit $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      Future<void> tap(Finder f) async {
        if (f.evaluate().isEmpty) {
          await tester.scrollUntilVisible(
            f,
            150,
            scrollable: find.byType(Scrollable).first,
          );
        }
        await tester.ensureVisible(f.first);
        await tester.pumpAndSettle();
        await tester.tap(f.first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      Future<void> tab(String label) => tap(
        find.descendant(
          of: find.byType(BottomNavigationBar),
          matching: find.text(label),
        ),
      );
      await tester.pumpWidget(const AdiFolio());
      await tester.pumpAndSettle();
      await tap(find.text('Tentang saya'));
      expect(
        find.text('S1 Teknik Informatika · Universitas AKI'),
        findsOneWidget,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tab('Favorit');
      await tap(find.text('Jelajahi proyek'));
      expect(find.byType(ProjectsScreen), findsOneWidget);
      await tap(find.text('ULAB Mobile'));
      expect(
        tester.widget<DetailScreen>(find.byType(DetailScreen)).project.id,
        'ulabmobile',
      );
      await tester.scrollUntilVisible(
        find.text('ULAB Mobile'),
        140,
        scrollable: find
            .descendant(
              of: find.byType(DetailScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tap(find.byTooltip('Kembali'));
      await tap(find.byTooltip('Galeri'));
      await tap(find.text('U-Lab UMRO'));
      expect(
        tester.widget<DetailScreen>(find.byType(DetailScreen)).project.id,
        'ulab',
      );
      await tester.scrollUntilVisible(
        find.text('PLN Nusantara Power'),
        140,
        scrollable: find
            .descendant(
              of: find.byType(DetailScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('PLN Nusantara Power'), findsOneWidget);
      await tap(find.text('Simpan ke favorit'));
      expect(find.byType(GalleryScreen), findsOneWidget);
      await tab('Favorit');
      expect(find.text('U-Lab UMRO'), findsOneWidget);
      expect(find.text('ULAB Mobile'), findsNothing);
      expect(
        (await SharedPreferences.getInstance()).getStringList('saved-projects'),
        ['ulab'],
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(const AdiFolio());
      await tester.pumpAndSettle();
      await tab('Favorit');
      await tap(find.text('U-Lab UMRO'));
      await tap(find.text('Hapus dari favorit'));
      expect(find.text('Belum ada proyek tersimpan'), findsOneWidget);
      expect(
        (await SharedPreferences.getInstance()).getStringList('saved-projects'),
        isEmpty,
      );
      await tab('Profil');
      expect(find.text('Pendidikan'), findsOneWidget);
      await tab('Beranda');
      await tester.drag(find.byType(ListView).first, const Offset(0, -290));
      await tester.pumpAndSettle();
      await tap(find.text('Lihat semua'));
      expect(find.byType(ProjectsScreen), findsOneWidget);
    });
  }
}
