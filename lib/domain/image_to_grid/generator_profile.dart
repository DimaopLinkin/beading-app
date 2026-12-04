import 'package:equatable/equatable.dart';

/// Набор калибровок генератора «фото → схема»: все зашитые раньше числа, от которых зависит, какие нитки и бленды
/// выбирает генератор. Лежит в настройках мастера и в рецепте (рядом с `GeneratorVersion`, ADR-0009).
///
/// Два готовых набора: [current] («Текущий», то, что считало приложение до появления наборов) и [november13] («13 ноября»:
/// бленды по правилам T74 — пары по ΔE76 не дальше 30 и не больше четырёх предложений). Числа можно менять руками
/// ([copyWith]): такой набор получает [customId]. Набор без записи в рецепте — [current]: старые рецепты считаются
/// как раньше.
final class GeneratorProfile extends Equatable {
  const GeneratorProfile({
    this.id = currentId,
    this.snapCandidates = 6,
    this.snapSlackDeltaE = 6,
    this.foreignPenaltyDeltaE = 3,
    this.chromaSlack = 3,
    this.chromaPenalty = 1,
    this.blendLegacyPairDeltaE,
    this.blendMaxPairChroma = 30,
    this.blendMaxPairLightness = 40,
    this.blendMaxSuggestions,
    this.blendMargin = 1.5,
    this.blendMinCells = 6,
    this.blendMinGain = 2,
    this.shadowFadeL = 40,
    this.shadowPenaltyPerGamma = 5,
  });

  static const String currentId = 'current';
  static const String november13Id = 'november13';
  static const String customId = 'custom';

  /// «Текущий»: поведение приложения до появления наборов.
  static const GeneratorProfile current = GeneratorProfile();

  /// «13 ноября»: правила блендов до T84 (PR #206): пара годится, если нитки не дальше 30 ΔE76 друг от друга, и
  /// предложений не больше четырёх.
  static const GeneratorProfile november13 = GeneratorProfile(
    id: november13Id,
    blendLegacyPairDeltaE: 30,
    blendMaxSuggestions: 4,
  );

  /// Готовые наборы, в порядке показа.
  static const List<GeneratorProfile> presets = <GeneratorProfile>[current, november13];

  /// Готовый набор по [id]; `null` — набор не готовый (свой).
  static GeneratorProfile? preset(String id) {
    for (final GeneratorProfile p in presets) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// `current`, `november13` или `custom` (числа правили руками).
  final String id;

  /// Привязка к каталогу без пикселей: сколько ближайших ниток смотрит центр кластера, если лучшая уже занята.
  final int snapCandidates;

  /// Насколько (ΔE2000) запасная нитка может быть дальше лучшей.
  final double snapSlackDeltaE;

  /// Штраф нитки не основного бренда при выборе палитры, ΔE2000.
  final double foreignPenaltyDeltaE;

  /// Порог потери насыщенности (C*), с которого нитка получает надбавку.
  final double chromaSlack;

  /// Вес надбавки за потерю насыщенности; 0 — чистый ΔE2000.
  final double chromaPenalty;

  /// Бленды по правилу «13 ноября»: пара годится при расстоянии ниток ΔE76 не больше этого числа. `null` — правило
  /// по оттенку и светлоте ([blendMaxPairChroma], [blendMaxPairLightness]).
  final double? blendLegacyPairDeltaE;

  /// Расстояние пары ниток на плоскости цвета Δab, не больше.
  final double blendMaxPairChroma;

  /// Разница светлоты пары ниток |ΔL|, не больше.
  final double blendMaxPairLightness;

  /// Сколько предложений блендов самое большее; `null` — `max(4, цветов ~/ 4)`.
  final int? blendMaxSuggestions;

  /// На сколько (ΔE76) бленд должен быть ближе к клетке, чем лучшая одиночная нитка.
  final double blendMargin;

  /// Сколько клеток минимум в предложении бленда.
  final int blendMinCells;

  /// Средний выигрыш предложения по ΔE2000, не меньше.
  final double blendMinGain;

  /// Светлота Lab, выше которой подъём теней ничего не меняет.
  final double shadowFadeL;

  /// Цена силы подъёма в автоподборе теней.
  final double shadowPenaltyPerGamma;

  bool get isCurrent => this == current;

  /// Набор с изменёнными числами; метка набора становится [customId], если числа отличаются от готового набора.
  GeneratorProfile copyWith({
    int? snapCandidates,
    double? snapSlackDeltaE,
    double? foreignPenaltyDeltaE,
    double? chromaSlack,
    double? chromaPenalty,
    double? blendLegacyPairDeltaE,
    bool clearBlendLegacyPairDeltaE = false,
    double? blendMaxPairChroma,
    double? blendMaxPairLightness,
    int? blendMaxSuggestions,
    bool clearBlendMaxSuggestions = false,
    double? blendMargin,
    int? blendMinCells,
    double? blendMinGain,
    double? shadowFadeL,
    double? shadowPenaltyPerGamma,
  }) {
    final GeneratorProfile edited = GeneratorProfile(
      id: id,
      snapCandidates: snapCandidates ?? this.snapCandidates,
      snapSlackDeltaE: snapSlackDeltaE ?? this.snapSlackDeltaE,
      foreignPenaltyDeltaE: foreignPenaltyDeltaE ?? this.foreignPenaltyDeltaE,
      chromaSlack: chromaSlack ?? this.chromaSlack,
      chromaPenalty: chromaPenalty ?? this.chromaPenalty,
      blendLegacyPairDeltaE: clearBlendLegacyPairDeltaE ? null : blendLegacyPairDeltaE ?? this.blendLegacyPairDeltaE,
      blendMaxPairChroma: blendMaxPairChroma ?? this.blendMaxPairChroma,
      blendMaxPairLightness: blendMaxPairLightness ?? this.blendMaxPairLightness,
      blendMaxSuggestions: clearBlendMaxSuggestions ? null : blendMaxSuggestions ?? this.blendMaxSuggestions,
      blendMargin: blendMargin ?? this.blendMargin,
      blendMinCells: blendMinCells ?? this.blendMinCells,
      blendMinGain: blendMinGain ?? this.blendMinGain,
      shadowFadeL: shadowFadeL ?? this.shadowFadeL,
      shadowPenaltyPerGamma: shadowPenaltyPerGamma ?? this.shadowPenaltyPerGamma,
    );
    // Метка: совпало с готовым набором — его метка, иначе «свой».
    for (final GeneratorProfile p in presets) {
      if (edited._sameNumbers(p)) return p;
    }
    return edited._withId(customId);
  }

  GeneratorProfile _withId(String newId) => GeneratorProfile(
    id: newId,
    snapCandidates: snapCandidates,
    snapSlackDeltaE: snapSlackDeltaE,
    foreignPenaltyDeltaE: foreignPenaltyDeltaE,
    chromaSlack: chromaSlack,
    chromaPenalty: chromaPenalty,
    blendLegacyPairDeltaE: blendLegacyPairDeltaE,
    blendMaxPairChroma: blendMaxPairChroma,
    blendMaxPairLightness: blendMaxPairLightness,
    blendMaxSuggestions: blendMaxSuggestions,
    blendMargin: blendMargin,
    blendMinCells: blendMinCells,
    blendMinGain: blendMinGain,
    shadowFadeL: shadowFadeL,
    shadowPenaltyPerGamma: shadowPenaltyPerGamma,
  );

  bool _sameNumbers(GeneratorProfile o) => _withId('') == o._withId('');

  /// Запись в рецепт: метка и все числа (набор, который правили, читается без готового набора).
  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'snapCandidates': snapCandidates,
    'snapSlack': snapSlackDeltaE,
    'foreignPenalty': foreignPenaltyDeltaE,
    'chromaSlack': chromaSlack,
    'chromaPenalty': chromaPenalty,
    'blendLegacyPair': blendLegacyPairDeltaE,
    'blendPairChroma': blendMaxPairChroma,
    'blendPairLightness': blendMaxPairLightness,
    'blendMax': blendMaxSuggestions,
    'blendMargin': blendMargin,
    'blendMinCells': blendMinCells,
    'blendMinGain': blendMinGain,
    'shadowFadeL': shadowFadeL,
    'shadowPenalty': shadowPenaltyPerGamma,
  };

  /// Читает запись; непонятная или отсутствующая — [current]. Недостающие числа берутся у [current].
  factory GeneratorProfile.fromJson(Object? json) {
    if (json is! Map<String, Object?>) return current;
    final Object? id = json['id'];
    if (id is! String) return current;
    double d(String key, double fallback) => (json[key] as num?)?.toDouble() ?? fallback;
    int i(String key, int fallback) => (json[key] as num?)?.toInt() ?? fallback;
    return GeneratorProfile(
      id: id,
      snapCandidates: i('snapCandidates', current.snapCandidates),
      snapSlackDeltaE: d('snapSlack', current.snapSlackDeltaE),
      foreignPenaltyDeltaE: d('foreignPenalty', current.foreignPenaltyDeltaE),
      chromaSlack: d('chromaSlack', current.chromaSlack),
      chromaPenalty: d('chromaPenalty', current.chromaPenalty),
      blendLegacyPairDeltaE: (json['blendLegacyPair'] as num?)?.toDouble(),
      blendMaxPairChroma: d('blendPairChroma', current.blendMaxPairChroma),
      blendMaxPairLightness: d('blendPairLightness', current.blendMaxPairLightness),
      blendMaxSuggestions: (json['blendMax'] as num?)?.toInt(),
      blendMargin: d('blendMargin', current.blendMargin),
      blendMinCells: i('blendMinCells', current.blendMinCells),
      blendMinGain: d('blendMinGain', current.blendMinGain),
      shadowFadeL: d('shadowFadeL', current.shadowFadeL),
      shadowPenaltyPerGamma: d('shadowPenalty', current.shadowPenaltyPerGamma),
    );
  }

  @override
  List<Object?> get props => <Object?>[
    id,
    snapCandidates,
    snapSlackDeltaE,
    foreignPenaltyDeltaE,
    chromaSlack,
    chromaPenalty,
    blendLegacyPairDeltaE,
    blendMaxPairChroma,
    blendMaxPairLightness,
    blendMaxSuggestions,
    blendMargin,
    blendMinCells,
    blendMinGain,
    shadowFadeL,
    shadowPenaltyPerGamma,
  ];
}
