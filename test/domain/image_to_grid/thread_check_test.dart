import 'package:beading/domain/catalog/catalog_color.dart';
import 'package:beading/domain/catalog/catalog_material.dart';
import 'package:beading/domain/image_to_grid/palette_constraint.dart';
import 'package:beading/domain/image_to_grid/palette_entry.dart';
import 'package:beading/domain/image_to_grid/thread_check.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_catalog_repository.dart';

CatalogColor thread(String brand, String code, String hex) =>
    catalogColor(code, code, hex, brand: brand, material: CatalogMaterial.floss, series: 'Floss');

void main() {
  final CatalogColor dmcRed = thread('DMC', '666', '#E31D42');
  final CatalogColor dmcDark = thread('DMC', '815', '#87071F');
  final CatalogColor gammaRed = thread('Гамма', '0101', '#E8203F');
  final CatalogColor anchorPink = thread('Anchor', '25', '#F0A0B0');
  final List<CatalogColor> catalog = <CatalogColor>[dmcRed, dmcDark, gammaRed, anchorPink];
  const Rgb source = Rgb(0xE8, 0x20, 0x3F);

  PaletteConstraint constraint({String? preferred = 'DMC'}) => PaletteConstraint.catalog(
    catalog,
    material: CatalogMaterial.floss,
    preferredBrand: preferred,
  );

  ThreadCheck check(PaletteEntry chosen, List<PaletteEntry> palette, {PaletteConstraint? limit}) =>
      ThreadChecker.check(source: source, constraint: limit ?? constraint(), palette: palette, chosen: chosen)!;

  test('выбрана ближайшая нитка каталога: вердикт «ближайшая»', () {
    final ThreadCheck result = check(
      PaletteEntry.fromCatalog(gammaRed),
      <PaletteEntry>[PaletteEntry.fromCatalog(gammaRed)],
      limit: constraint(preferred: null),
    );

    expect(result.verdict, ThreadVerdict.nearest);
    expect(result.top.first.entry.catalog, gammaRed);
    expect(result.top.first.chosen, isTrue);
    expect(result.top.first.inPalette, isTrue);
  });

  test('ближайшая у чужого бренда, но штраф предпочтительного бренда её обошёл: «приоритет бренда»', () {
    final ThreadCheck result = check(
      PaletteEntry.fromCatalog(dmcRed),
      <PaletteEntry>[PaletteEntry.fromCatalog(dmcRed), PaletteEntry.fromCatalog(gammaRed)],
    );

    expect(result.top.first.entry.catalog, gammaRed);
    expect(result.verdict, ThreadVerdict.brandPreferred);
    expect(result.gap, greaterThan(0));
  });

  test('ближайшей нитки нет в палитре схемы: «не вошла в палитру»', () {
    final ThreadCheck result = check(
      PaletteEntry.fromCatalog(dmcRed),
      <PaletteEntry>[PaletteEntry.fromCatalog(dmcRed)],
      limit: PaletteConstraint.catalog(
        <CatalogColor>[dmcRed, gammaRed],
        material: CatalogMaterial.floss,
        preferredBrand: 'Гамма',
        foreignPenaltyDeltaE: 0,
      ),
    );

    expect(result.top.first.entry.catalog, gammaRed);
    expect(result.top.first.inPalette, isFalse);
    expect(result.verdict, ThreadVerdict.notInPalette);
  });

  test('в палитре ближе есть, а клетка взяла другую: «палитра ближе»', () {
    final ThreadCheck result = check(
      PaletteEntry.fromCatalog(dmcDark),
      <PaletteEntry>[PaletteEntry.fromCatalog(dmcDark), PaletteEntry.fromCatalog(gammaRed)],
      limit: constraint(preferred: null),
    );

    expect(result.verdict, ThreadVerdict.paletteHasNearer);
  });

  test('топ отсортирован по ΔE, отмечены нитки палитры и выбранная', () {
    final ThreadCheck result = check(
      PaletteEntry.fromCatalog(dmcRed),
      <PaletteEntry>[PaletteEntry.fromCatalog(dmcRed)],
      limit: constraint(preferred: null),
    );

    final List<double> deltas = <double>[for (final ThreadCandidate c in result.top) c.deltaE];
    expect(deltas, orderedEquals(<double>[...deltas]..sort()));
    expect(result.top, hasLength(4));
    expect(result.top.where((c) => c.chosen).single.entry.catalog, dmcRed);
    expect(result.top.where((c) => c.inPalette).map((c) => c.entry.catalog), <CatalogColor?>[dmcRed]);
  });

  test('число строк ограничено count', () {
    final ThreadCheck result = ThreadChecker.check(
      source: source,
      constraint: constraint(),
      palette: <PaletteEntry>[PaletteEntry.fromCatalog(dmcRed)],
      chosen: PaletteEntry.fromCatalog(dmcRed),
      count: 2,
    )!;

    expect(result.top, hasLength(2));
  });

  test('выбранной нитки нет среди первых строк: она дописывается отдельно', () {
    final ThreadCheck result = ThreadChecker.check(
      source: source,
      constraint: constraint(preferred: null),
      palette: <PaletteEntry>[PaletteEntry.fromCatalog(anchorPink)],
      chosen: PaletteEntry.fromCatalog(anchorPink),
      count: 2,
    )!;

    expect(result.top.last.entry.catalog, anchorPink);
    expect(result.top.last.chosen, isTrue);
  });

  test('свободная палитра без каталога: проверять нечего', () {
    final ThreadCheck? result = ThreadChecker.check(
      source: source,
      constraint: const PaletteConstraint.free(),
      palette: const <PaletteEntry>[PaletteEntry(rgb: source)],
      chosen: const PaletteEntry(rgb: source),
    );

    expect(result, isNull);
  });
}
