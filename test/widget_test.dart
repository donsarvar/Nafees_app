import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nafees_app/app/app.dart';
import 'package:nafees_app/core/storage/preferences_provider.dart';

Future<Widget> _createTestApp({
  Map<String, Object> initialPrefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(initialPrefs);
  final prefs = await SharedPreferences.getInstance();
  return ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: const NafeesApp(),
  );
}

Future<void> _advanceFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 550));
}

Future<void> _centerAndTap(WidgetTester tester, Finder finder) async {
  await Scrollable.ensureVisible(tester.element(finder), alignment: 0.45);
  await _advanceFrames(tester);
  await tester.tap(finder);
  await _advanceFrames(tester);
}

void main() {
  testWidgets(
    'Home Screen renders Uzbek default in Light mode without overflow across 360-430px',
    (tester) async {
      for (final width in [360.0, 375.0, 390.0, 402.0, 430.0]) {
        await tester.binding.setSurfaceSize(Size(width, 844));
        final app = await _createTestApp();
        await tester.pumpWidget(app);
        await _advanceFrames(tester);

        expect(find.text('NAFEES'), findsOneWidget);
        expect(find.text('THE ART OF CONNECTION'), findsOneWidget);
        expect(find.text('Bosh sahifa'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
      await tester.binding.setSurfaceSize(null);
    },
  );

  testWidgets('Theme and language preferences persist in SharedPreferences', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(402, 874));
    final app = await _createTestApp(initialPrefs: {'nafees.locale': 'en'});
    await tester.pumpWidget(app);
    await _advanceFrames(tester);

    // Switch to Profile tab
    await tester.tap(find.text('Profile'));
    await _advanceFrames(tester);

    expect(find.text('Your profile'), findsOneWidget);

    // Switch theme to Dark
    await _centerAndTap(tester, find.text('Dark'));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('nafees.theme_mode'), 'dark');

    // Switch language to Russian
    await _centerAndTap(tester, find.text('Русский'));
    expect(prefs.getString('nafees.locale'), 'ru');
    expect(find.text('Язык'), findsOneWidget);
    expect(find.text('Тёмная'), findsOneWidget);

    await tester.binding.setSurfaceSize(null);
  });

  testWidgets(
    'Navigation switches across 5 tabs and opens Cycle Center from Profile',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(402, 874));
      final app = await _createTestApp(initialPrefs: {'nafees.locale': 'en'});
      await tester.pumpWidget(app);
      await _advanceFrames(tester);

      await tester.tap(find.text('Discover'));
      await _advanceFrames(tester);
      expect(find.text('A moment to discover'), findsOneWidget);

      await tester.tap(find.text('Learn'));
      await _advanceFrames(tester);
      expect(find.text('Categories'), findsOneWidget);
      expect(find.text('Orgasm & Physiology'), findsOneWidget);

      await tester.tap(find.text('Couple'));
      await _advanceFrames(tester);
      await tester.scrollUntilVisible(
        find.text('Dual Consent Protection'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await _advanceFrames(tester);
      expect(find.text('Dual Consent Protection'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await _advanceFrames(tester);
      await tester.scrollUntilVisible(
        find.text('Cycle Center'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await _centerAndTap(tester, find.text('Cycle Center'));

      expect(find.text('Cycle Center'), findsOneWidget);
      expect(find.textContaining('informational only'), findsOneWidget);

      await tester.binding.setSurfaceSize(null);
    },
  );

  testWidgets(
    'Home Screen opens Daily Spin sheet and reveals Spin now button',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(402, 874));
      final app = await _createTestApp(initialPrefs: {'nafees.locale': 'en'});
      await tester.pumpWidget(app);
      await _advanceFrames(tester);

      await tester.scrollUntilVisible(
        find.text('Daily Spin'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await _centerAndTap(tester, find.text('Daily Spin'));

      expect(find.text('Spin to reveal a new idea for today.'), findsOneWidget);
      expect(find.text('Spin now'), findsNWidgets(2));
      await tester.binding.setSurfaceSize(null);
    },
  );
}
