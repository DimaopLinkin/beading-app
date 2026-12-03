import 'package:beading/domain/catalog/catalog_color.dart';
import 'package:beading/domain/image_to_grid/palette_constraint.dart';
import 'package:beading/domain/image_to_grid/palette_entry.dart';
import 'package:beading/domain/palette/lab.dart';
import 'package:beading/domain/palette/nearest_color_matcher.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:equatable/equatable.dart';

/// Почему клетка получила не самую близкую по ΔE2000 нитку каталога (T111).
enum ThreadVerdict {
  /// Выбрана самая близкая нитка каталога.
  nearest,

  /// Ближе нитка другого бренда, но основной бренд (приоритет, штраф [PaletteConstraint.foreignPenaltyDeltaE]) выиграл.
  brandPreferred,

  /// Ближайшей нитки нет в палитре схемы: лимит числа цветов, нитку заняли соседи или она не набрала клеток.
  notInPalette,

  /// В палитре схемы есть нитка ближе: клетка взяла другую при раскладке (голоса пикселей клетки, сглаживание, очистка).
  paletteHasNearer,
}

/// Строка проверки: нитка каталога, её ΔE2000 до цвета фото (без штрафа бренда) и положение в схеме.
final class ThreadCandidate extends Equatable {
  const ThreadCandidate({required this.entry, required this.deltaE, required this.inPalette, required this.chosen});

  final PaletteEntry entry;
  final double deltaE;

  /// Нитка есть в палитре схемы (в том числе как часть бленда).
  final bool inPalette;

  /// Эту нитку получила клетка.
  final bool chosen;

  @override
  List<Object?> get props => <Object?>[entry, deltaE, inPalette, chosen];
}

/// Итог проверки клетки: цвет фото, выбранная нитка и ближайшие нитки каталога.
final class ThreadCheck extends Equatable {
  const ThreadCheck({
    required this.source,
    required this.chosen,
    required this.chosenDeltaE,
    required this.top,
    required this.verdict,
  });

  /// Цвет клетки на фото.
  final Rgb source;
  final PaletteEntry chosen;

  /// ΔE2000 от цвета фото до выбранной нитки.
  final double chosenDeltaE;

  /// Самые близкие нитки каталога по возрастанию ΔE; выбранная, если она не вошла, дописана последней.
  final List<ThreadCandidate> top;

  final ThreadVerdict verdict;

  /// На сколько ΔE выбранная нитка дальше самой близкой; не меньше нуля.
  double get gap => chosenDeltaE - top.first.deltaE < 0 ? 0 : chosenDeltaE - top.first.deltaE;

  @override
  List<Object?> get props => <Object?>[source, chosen, chosenDeltaE, top, verdict];
}

/// Наглядная проверка выбора нитки: цвет клетки на фото против всего каталога (T111). Только считает, схему не меняет.
abstract final class ThreadChecker {
  /// Допуск «то же самое расстояние», ΔE2000.
  static const double _same = 0.05;

  /// `null` без каталога: у свободной палитры цвета взяты с самого фото.
  static ThreadCheck? check({
    required Rgb source,
    required PaletteConstraint constraint,
    required List<PaletteEntry> palette,
    required PaletteEntry chosen,
    int count = 5,
  }) {
    final List<PaletteEntry>? candidates = constraint.candidates;
    if (candidates == null || candidates.isEmpty) return null;
    // Расстояния без штрафа бренда: штраф показывается отдельным вердиктом, а не прячется в числе.
    final NearestColorMatcher<PaletteEntry> raw = NearestColorMatcher<PaletteEntry>(candidates, rgbOf: (e) => e.rgb);
    final Set<CatalogColor> used = <CatalogColor>{
      for (final PaletteEntry e in palette) ...<CatalogColor>[?e.catalog, ?e.blendPartner],
    };
    final Set<CatalogColor> picked = <CatalogColor>{?chosen.catalog, ?chosen.blendPartner};
    ThreadCandidate row(ColorMatch<PaletteEntry> m) {
      final CatalogColor? c = m.item.catalog;
      return ThreadCandidate(
        entry: m.item,
        deltaE: m.deltaE,
        inPalette: c != null && used.contains(c),
        chosen: c != null && picked.contains(c),
      );
    }

    final List<ThreadCandidate> top = <ThreadCandidate>[
      for (final ColorMatch<PaletteEntry> m in raw.nearest(source, count: count)) row(m),
    ];
    final double chosenDelta = deltaE2000(Lab.fromRgb(source), Lab.fromRgb(chosen.rgb));
    if (!top.any((t) => t.chosen)) {
      top.add(ThreadCandidate(entry: chosen, deltaE: chosenDelta, inPalette: true, chosen: true));
    }

    final ThreadCandidate best = top.first;
    final ThreadVerdict verdict;
    if (chosenDelta <= best.deltaE + _same) {
      verdict = ThreadVerdict.nearest;
    } else if (constraint.penaltyOf(best.entry) + best.deltaE >= constraint.penaltyOf(chosen) + chosenDelta - _same &&
        constraint.penaltyOf(best.entry) > constraint.penaltyOf(chosen)) {
      verdict = ThreadVerdict.brandPreferred;
    } else if (!best.inPalette) {
      verdict = ThreadVerdict.notInPalette;
    } else {
      verdict = ThreadVerdict.paletteHasNearer;
    }
    return ThreadCheck(source: source, chosen: chosen, chosenDeltaE: chosenDelta, top: top, verdict: verdict);
  }
}
