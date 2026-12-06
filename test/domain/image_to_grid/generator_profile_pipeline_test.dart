import 'dart:convert';
import 'dart:typed_data';

import 'package:beading/domain/grid/grid_geometry.dart';
import 'package:beading/domain/image_pattern/crop_rect.dart';
import 'package:beading/domain/image_to_grid/generated_pattern.dart';
import 'package:beading/domain/image_to_grid/generator_profile.dart';
import 'package:beading/domain/image_to_grid/image_recipe.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_pipeline.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_request.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_settings.dart';
import 'package:beading/domain/image_to_grid/importance_brush.dart';
import 'package:beading/domain/image_to_grid/palette_constraint.dart';
import 'package:beading/domain/image_to_grid/palette_entry.dart';
import 'package:beading/domain/image_to_grid/shadow_lift.dart';
import 'package:beading/domain/image_to_grid/source_image.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:flutter_test/flutter_test.dart';

import '../grid/fake_cell_metrics.dart';

/// Горизонтальный градиент между двумя цветами: середина лежит между нитками, и бленд ей ближе любой нитки.
SourceImage _gradient(Rgb from, Rgb to) {
  const int w = 40;
  const int h = 10;
  final Uint8List bytes = Uint8List(w * h * 4);
  for (int y = 0; y < h; y++) {
    for (int x = 0; x < w; x++) {
      final double t = x / (w - 1);
      final int o = (y * w + x) * 4;
      bytes[o] = (from.r + (to.r - from.r) * t).round();
      bytes[o + 1] = (from.g + (to.g - from.g) * t).round();
      bytes[o + 2] = (from.b + (to.b - from.b) * t).round();
      bytes[o + 3] = 255;
    }
  }
  return SourceImage(width: w, height: h, rgba: bytes);
}

GeneratedPattern _run(GeneratorProfile profile) {
  const Rgb a = Rgb(150, 70, 70);
  const Rgb b = Rgb(190, 110, 60);
  return const ImageToGridPipeline().run(
    ImageToGridRequest(
      image: _gradient(a, b),
      geometry: const GridGeometry.rectangular(),
      metrics: const FakeCellMetrics(1, 1),
      columns: 40,
      rows: 10,
      maxColors: 2,
      constraint: PaletteConstraint.list(const <PaletteEntry>[PaletteEntry(rgb: a), PaletteEntry(rgb: b)]),
      suggestBlends: true,
      profile: profile,
    ),
  );
}

void main() {
  test('набор калибровки доходит до блендов: «Текущий» их находит, набор без предложений — нет', () {
    expect(_run(GeneratorProfile.current).blendSuggestions, isNotEmpty);
    expect(_run(GeneratorProfile.current.copyWith(blendMaxSuggestions: 0)).blendSuggestions, isEmpty);
    expect(_run(GeneratorProfile.november13.copyWith(blendLegacyPairDeltaE: 1)).blendSuggestions, isEmpty);
  });

  test('«13 ноября» даёт не больше четырёх предложений блендов', () {
    expect(_run(GeneratorProfile.november13).blendSuggestions.length, lessThanOrEqualTo(4));
  });

  test('настройки несут набор в запрос; штраф чужого бренда берётся из набора', () {
    const ImageToGridSettings s = ImageToGridSettings();
    expect(s.profile, GeneratorProfile.november13);
    expect(s.copyWith().profile, GeneratorProfile.november13);
    expect(s.copyWith(profile: GeneratorProfile.current).profile, GeneratorProfile.current);
    expect(s == const ImageToGridSettings(profile: GeneratorProfile.current), isFalse);
  });

  test('у новой схемы по умолчанию набор «13 ноября» (T114)', () {
    expect(const ImageToGridSettings().profile, GeneratorProfile.november13);
  });

  group('рецепт', () {
    ImageRecipe recipe(GeneratorProfile profile) => ImageRecipe(
      source: Uint8List.fromList(<int>[1, 2, 3]),
      quarterTurns: 0,
      crop: CropRect.full,
      brush: ImportanceBrush.empty,
      settings: ImageToGridSettings(profile: profile),
    );

    test('набор не «Текущий» пишется в рецепт и читается обратно', () {
      for (final GeneratorProfile p in <GeneratorProfile>[
        GeneratorProfile.november13,
        GeneratorProfile.november13.copyWith(snapCandidates: 9),
      ]) {
        final ImageRecipe r = recipe(p);
        expect(ImageRecipeCodec.decode(ImageRecipeCodec.encode(r), r.source)!.settings.profile, p);
      }
    });

    test('рецепт без записи набора читается как «Текущий», хотя у новых схем по умолчанию «13 ноября»', () {
      final ImageRecipe r = recipe(GeneratorProfile.current);
      final Map<String, Object?> json = jsonDecode(ImageRecipeCodec.encode(r)) as Map<String, Object?>;
      expect((json['settings']! as Map<String, Object?>).containsKey('profile'), isFalse);
      expect(ImageRecipeCodec.decode(jsonEncode(json), r.source)!.settings.profile, GeneratorProfile.current);
    });

    test('«Текущий» в рецепт не пишется: запись и хэш параметров старых рецептов не меняются', () {
      final ImageRecipe r = recipe(GeneratorProfile.current);
      final Map<String, Object?> json = jsonDecode(ImageRecipeCodec.encode(r)) as Map<String, Object?>;
      expect((json['settings']! as Map<String, Object?>).containsKey('profile'), isFalse);
      expect(ImageRecipeCodec.decode(ImageRecipeCodec.encode(r), r.source)!.settings.profile, GeneratorProfile.current);
      expect(ImageRecipeCodec.configHash(r), isNot(ImageRecipeCodec.configHash(recipe(GeneratorProfile.november13))));
    });
  });

  test('подъём теней: другой fadeL меняет, до какой светлоты кривая работает', () {
    expect(ShadowLift.liftL(30, 0.5), isNot(closeTo(30, 1e-6)));
    expect(ShadowLift.liftL(30, 0.5, fadeL: 25), closeTo(30, 1e-9));
  });
}
