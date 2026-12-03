import 'dart:convert';

import 'package:beading/domain/image_to_grid/generator_profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('«Текущий» — числа, что были зашиты в генераторе до наборов', () {
    const GeneratorProfile p = GeneratorProfile.current;
    expect(p.id, GeneratorProfile.currentId);
    expect(p.snapCandidates, 6);
    expect(p.snapSlackDeltaE, 6);
    expect(p.foreignPenaltyDeltaE, 3);
    expect((p.chromaSlack, p.chromaPenalty), (3, 1));
    expect(p.blendLegacyPairDeltaE, isNull);
    expect((p.blendMaxPairChroma, p.blendMaxPairLightness), (30, 40));
    expect(p.blendMaxSuggestions, isNull);
    expect((p.blendMargin, p.blendMinCells, p.blendMinGain), (1.5, 6, 2));
    expect((p.shadowFadeL, p.shadowPenaltyPerGamma), (40, 5));
    expect(p.isCurrent, isTrue);
  });

  test('«13 ноября» отличается от текущего только блендами: пары по ΔE76 ≤ 30 и не больше четырёх', () {
    const GeneratorProfile p = GeneratorProfile.november13;
    expect(p.id, GeneratorProfile.november13Id);
    expect(p.blendLegacyPairDeltaE, 30);
    expect(p.blendMaxSuggestions, 4);
    expect(p.copyWith(clearBlendLegacyPairDeltaE: true, clearBlendMaxSuggestions: true).id, GeneratorProfile.currentId);
  });

  test('правка числа даёт набор «свой»; возврат числа возвращает готовый набор', () {
    final GeneratorProfile edited = GeneratorProfile.current.copyWith(chromaPenalty: 2);
    expect(edited.id, GeneratorProfile.customId);
    expect(edited.chromaPenalty, 2);
    expect(edited.isCurrent, isFalse);
    expect(edited.copyWith(chromaPenalty: 1), GeneratorProfile.current);
  });

  test('запись в JSON и обратно сохраняет все числа, в том числе у «своего» набора', () {
    final GeneratorProfile custom = GeneratorProfile.november13.copyWith(
      snapCandidates: 8,
      blendMinCells: 9,
      shadowFadeL: 30,
    );
    final Object? json = jsonDecode(jsonEncode(custom.toJson()));
    expect(GeneratorProfile.fromJson(json), custom);
    for (final GeneratorProfile p in GeneratorProfile.presets) {
      expect(GeneratorProfile.fromJson(jsonDecode(jsonEncode(p.toJson()))), p);
    }
  });

  test('непонятная или отсутствующая запись читается как «Текущий»; недостающие числа берутся у него', () {
    expect(GeneratorProfile.fromJson(null), GeneratorProfile.current);
    expect(GeneratorProfile.fromJson('x'), GeneratorProfile.current);
    expect(GeneratorProfile.fromJson(const <String, Object?>{'id': 5}), GeneratorProfile.current);
    expect(
      GeneratorProfile.fromJson(const <String, Object?>{'id': 'november13', 'blendMax': 4}).blendMaxSuggestions,
      4,
    );
  });

  test('готовый набор находится по метке', () {
    expect(GeneratorProfile.preset('november13'), GeneratorProfile.november13);
    expect(GeneratorProfile.preset('custom'), isNull);
  });
}
