import 'package:beading/domain/catalog/catalog_material.dart';
import 'package:beading/domain/image_to_grid/palette_constraint.dart';
import 'package:beading/domain/image_to_grid/palette_entry.dart';
import 'package:beading/domain/image_to_grid/thread_check.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:beading/presentation/image_to_grid/thread_check_sheet.dart';
import 'package:beading/presentation/l10n/app_localizations.dart';
import 'package:beading/presentation/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_catalog_repository.dart';

Widget wrap(Widget child) => CupertinoApp(
  builder: AppTheme.builder,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: child,
);

void main() {
  testWidgets('лист показывает вердикт, нитки с ΔE и метки палитры', (tester) async {
    final dmc = catalogColor('666', 'Red', '#E31D42', brand: 'DMC', material: CatalogMaterial.floss);
    final gamma = catalogColor('0101', 'Алый', '#E8203F', brand: 'Гамма', material: CatalogMaterial.floss);
    final ThreadCheck check = ThreadChecker.check(
      source: const Rgb(0xE8, 0x20, 0x3F),
      constraint: PaletteConstraint.catalog([dmc, gamma], material: CatalogMaterial.floss, preferredBrand: 'DMC'),
      palette: <PaletteEntry>[PaletteEntry.fromCatalog(dmc)],
      chosen: PaletteEntry.fromCatalog(dmc),
    )!;

    await tester.pumpWidget(wrap(ThreadCheckSheet(check: check)));

    expect(find.byKey(const ValueKey<String>('thread-check-verdict')), findsOneWidget);
    expect(find.textContaining('приоритете'), findsOneWidget);
    expect(find.textContaining('Гамма 0101'), findsOneWidget);
    expect(find.textContaining('ΔE'), findsWidgets);
    expect(find.text('нет в палитре'), findsOneWidget);
  });

  testWidgets('для клетки без проверки — пояснение', (tester) async {
    await tester.pumpWidget(wrap(const ThreadCheckSheet(check: null)));

    expect(find.textContaining('проверить нечего'), findsOneWidget);
  });
}
