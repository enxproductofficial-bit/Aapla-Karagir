import 'package:aapla_karagir/app.dart';
import 'package:aapla_karagir/core/l10n/ak_localizations.dart';
import 'package:aapla_karagir/core/theme/ak_theme.dart';
import 'package:aapla_karagir/features/gallery/component_gallery_screen.dart';
import 'package:aapla_karagir/widgets/ak_category_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Customer flow starts in Marathi and reaches Home',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AaplaKaragirApp());
    expect(find.text('आपला कारागीर'), findsOneWidget);

    // Advance splash timer
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    // Onboarding Skip -> Language
    await tester.tap(find.text('वगळा'));
    await tester.pumpAndSettle();
    expect(find.text('मराठी'), findsOneWidget);
    expect(find.text('हिन्दी'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);

    // Continue -> Customer Home
    await tester.tap(find.text('पुढे जा'));
    await tester.pumpAndSettle();
    expect(find.text('सेवा'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Component Gallery handles 320dp width and 200% text scale',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('mr'),
        supportedLocales: AkLocalizations.supportedLocales,
        localizationsDelegates: const [
          AkLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: AkTheme.light(const Locale('mr')),
        home: ComponentGalleryScreen(
          currentLocale: const Locale('mr'),
          onLocaleChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final tileSize = tester.getSize(find.byType(AkCategoryTile).first);
    expect(tileSize.width, greaterThanOrEqualTo(96));
    expect(tileSize.height, greaterThanOrEqualTo(96));

    await tester.tap(find.text('२००% मजकूर आकार'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
