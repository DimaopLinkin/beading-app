import 'dart:math' as math;
import 'dart:typed_data';

import 'package:beading/domain/catalog/bead_finish_group.dart';
import 'package:beading/domain/catalog/bead_series.dart';
import 'package:beading/domain/catalog/catalog_color.dart';
import 'package:beading/domain/catalog/catalog_material.dart';
import 'package:beading/domain/grid/bead_size.dart';
import 'package:beading/domain/grid/cell_metrics.dart';
import 'package:beading/domain/grid/fabric.dart';
import 'package:beading/domain/grid/grid.dart';
import 'package:beading/domain/grid/grid_geometry.dart';
import 'package:beading/domain/image_pattern/crop_rect.dart';
import 'package:beading/domain/image_to_grid/background_stage.dart';
import 'package:beading/domain/image_to_grid/cell_labeler.dart';
import 'package:beading/domain/image_to_grid/cell_sampler.dart';
import 'package:beading/domain/image_to_grid/face_guide.dart';
import 'package:beading/domain/image_to_grid/face_palette_builder.dart';
import 'package:beading/domain/image_to_grid/face_step.dart';
import 'package:beading/domain/image_to_grid/frame_planner.dart';
import 'package:beading/domain/image_to_grid/generation_preset.dart';
import 'package:beading/domain/image_to_grid/generator_profile.dart';
import 'package:beading/domain/image_to_grid/image_mask_set.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_request.dart';
import 'package:beading/domain/image_to_grid/ordered_dither_step.dart';
import 'package:beading/domain/image_to_grid/palette_builder.dart';
import 'package:beading/domain/image_to_grid/palette_constraint.dart';
import 'package:beading/domain/image_to_grid/pattern_step.dart';
import 'package:beading/domain/image_to_grid/source_image.dart';
import 'package:beading/domain/image_to_grid/technique_geometry.dart';
import 'package:beading/domain/palette/catalog_ref.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:beading/domain/projects/craft.dart';
import 'package:equatable/equatable.dart';

/// Откуда брать цвета схемы.
enum PaletteSource {
  /// Только позиции каталога бисера (выбранный бренд и размер): схему можно собрать из магазинных цветов.
  catalog,

  /// Любые цвета, выбранные по самой картинке.
  free,
}

/// Как фото ложится в заданный размер схемы (T88a), когда высота задана ([ImageToGridSettings.rows]).
enum FrameFit {
  /// Рамка обрезки подгоняется под нужные пропорции, фото обрезается.
  crop,

  /// Всё фото остаётся, а по краям схемы добавляются пустые клетки (поля).
  margins,
}

/// Параметры мастера «Схема из картинки».
final class ImageToGridSettings extends Equatable {
  const ImageToGridSettings({
    this.technique = Technique.loom,
    this.beadSize = BeadSize.delica11,
    this.columns = defaultColumns,
    this.rows,
    this.fit = FrameFit.crop,
    this.maxColors = defaultMaxColors,
    this.paletteSource = PaletteSource.catalog,
    this.beadSeries,
    this.finishGroups = defaultFinishGroups,
    this.detailVoting = false,
    this.dither = false,
    this.useMasks = true,
    this.preset = GenerationPreset.detailed,
    this.steps = const <PatternStep>[],
    this.background = BackgroundMode.keep,
    this.outline = false,
    this.fabric = Fabric.standard,
    this.backstitch = false,
    this.blends = true,
    this.otherBrands = false,
    this.otherBrandsOnly = const <String>{},
    this.shadows,
    this.onlyStash = false,
    this.mixedStitches = false,
    this.profile = GeneratorProfile.november13,
  });

  static const int defaultColumns = 40;
  static const int minColumns = 8;
  static const int maxColumns = 120;

  /// Самая широкая вышивка, см: у Насти дома есть работа 80 × 200 см.
  static const double maxStitchWidthCm = 200;

  /// Самая узкая вышивка, см, и шаг размера: ширина и высота кратны 5 см.
  static const double minStitchWidthCm = 5;
  static const double stitchCmStep = 5;

  /// Самая высокая вышивка, см (T88a): как и ширина, до 200 см.
  static const double maxStitchHeightCm = 200;

  /// Самая низкая схема, рядов.
  static const int minRows = 1;

  /// Предел ползунка высоты схемы из бисера, рядов.
  static const int maxBeadRows = 240;

  /// Нижний предел ползунка высоты схемы из бисера, рядов.
  static const int minBeadRows = 8;

  /// Вышивка большая: 200 см на самой мелкой канве (Аида 20) — около 1575 крестиков; выше потолок не нужен.
  static const int maxStitchColumns = 1600;

  /// Ширина вышивки по умолчанию, см (T71); число крестиков зависит от канвы.
  static const double defaultStitchWidthCm = 60;
  static const int defaultStitchColors = 50;
  static const int defaultMaxColors = 8;
  static const int minColors = 2;

  /// Потолок числа цветов. Наборы и схемы: обычные 16–50 цветов, фотореалистичные большие — 84–108 и выше (A11); T89 поднял предел
  /// со 120 до 250 для больших вышивок (символов в [SymbolAssigner] хватает на все).
  static const int maxColorsLimit = 250;

  /// Отделки по умолчанию (T62): непрозрачный, матовый и блестящий бисер (Настя плетёт и тем, и другим).
  static const Set<BeadFinishGroup> defaultFinishGroups = <BeadFinishGroup>{
    BeadFinishGroup.solid,
    BeadFinishGroup.luster,
  };

  /// Техники мастера для [craft].
  static List<Technique> techniquesOf(Craft craft) => craft.techniques;

  /// Самая большая ширина схемы в ячейках для [craft].
  static int maxColumnsOf(Craft craft) => craft == Craft.crossStitch ? maxStitchColumns : maxColumns;

  final Technique technique;
  final BeadSize beadSize;

  /// Канва для вышивки (T46): плотность, «через N» и цвет; размер крестика и фон схемы берутся из неё.
  final Fabric fabric;

  /// Контуры-бэкстич из картинки (T49, только вышивка).
  final bool backstitch;

  /// Заменить области «посередине» двух ниток блендом (T57, только вышивка).
  final bool blends;

  /// Добирать нитки других производителей мулине (T86, только вышивка): основной бренд в приоритете, а где у него нет
  /// близкого цвета, схема берёт нитку Anchor или Гаммы. Не действует с [onlyStash] (запас и так из любых брендов).
  final bool otherBrands;

  /// У каких брендов добирать нитки при [otherBrands]: пусто — «Авто» (любой бренд каталога), иначе только эти (T90).
  /// Основной бренд сюда не входит, а если попал (после смены основного) — игнорируется ([allowsOtherBrand]).
  final Set<String> otherBrandsOnly;

  /// Сила подъёма глубоких теней фото (T87, только вышивка с палитрой из каталога), 0..100 %; `null` — «Авто»:
  /// сила подбирается по фото и ниткам. γ кривой — `1 − 0,5 · shadows / 100` (см. `ShadowLift`).
  final int? shadows;

  /// Брать цвета только из запаса пользовательницы (T34): мулине и бисер, которые у неё есть. Действует в режиме
  /// каталога; нехватка цветов в запасе не превращается в свободную палитру.
  final bool onlyStash;

  /// Смешанная техника (T72, только вышивка крестом): полукресты другой нитки поверх крестов для плавных переходов.
  final bool mixedStitches;

  /// Набор калибровок генератора: числа выбора ниток, блендов и подъёма теней. У новой схемы по умолчанию «13 ноября»
  /// (выбор Дмитрия, T114); набор «Текущий» в рецепт не пишется, и рецепт без записи читается как «Текущий».
  final GeneratorProfile profile;

  Craft get craft => technique.craft;

  /// Размер ячейки: бусина или крестик на канве.
  CellMetrics get metrics => craft == Craft.crossStitch ? fabric : beadSize;

  /// Ширина схемы в сантиметрах (вышивка).
  double get widthCm => fabric.cmForCells(columns);

  /// Высота вышивки в сантиметрах; только когда [rows] задана (иначе высота зависит от фото).
  double get heightCm {
    final int? cells = rows;
    if (cells == null) throw StateError('Высота не задана: она берётся по фото');
    return fabric.cmForCells(cells);
  }

  /// Можно ли оставлять поля из пустых клеток (T88c). На станке и в квадратном плетении ряд идёт через всю ширину
  /// полотна, пустой бусины в нём не оставить: там только обрезка.
  bool get supportsMargins => technique != Technique.loom && technique != Technique.square;

  /// Ширина схемы в ячейках.
  final int columns;

  /// Высота схемы в ячейках (T88a); `null` — по пропорциям фото, как раньше. Храним клетки, а не сантиметры.
  final int? rows;

  /// Что делать с фото, когда высота задана: обрезать под размер или оставить поля. При [rows] `null` не действует.
  final FrameFit fit;

  /// Сколько цветов в схеме самое большее.
  final int maxColors;
  final PaletteSource paletteSource;

  /// Серия бисера в палитре (T62); `null` — по бренду из настройки, а если и он пуст, Delica.
  final BeadSeries? beadSeries;

  /// Группы отделок, из которых берутся цвета (T62); всегда хотя бы одна.
  final Set<BeadFinishGroup> finishGroups;
  final bool dither;

  /// Голосование с весом заметности (T64): тонкие линии и блики не растворяются в клетке и защищены от очистки.
  /// Выключено, пока предустановки не настроены (T66); без предустановки ни на что не влияет.
  final bool detailVoting;

  /// Учитывать лица и объект, найденные на фото (T48), как «важное». Без найденных масок ни на что не влияет.
  final bool useMasks;

  /// Предустановка стадий генератора: подготовка фото, палитра с акцентами, голосование, сглаживание и очистка.
  /// `null` — путь T24 без новых стадий (для сравнения и тестов).
  final GenerationPreset? preset;

  /// Дополнительные шаги после очистки предустановки (контуры, слои): расширение для T49 и дальше.
  final List<PatternStep> steps;

  /// Палитра для черновика: выборка пикселей и итераций вдвое-вчетверо меньше, цвета чуть грубее, расчёт быстрее.
  static const AccentPaletteBuilder draftPaletteBuilder = AccentPaletteBuilder(sampleSize: 5000, iterations: 10);
  static const FaceAwarePaletteBuilder draftFacePaletteBuilder = FaceAwarePaletteBuilder(inner: draftPaletteBuilder);

  /// Что делать с фоном: действует, только если у мастера есть маска объекта (T48); без неё настройку не показывают.
  final BackgroundMode background;

  /// Обводка объекта одной клеткой тёмного цвета (только бисер, нужна маска объекта).
  final bool outline;

  GridGeometry get geometry => geometryForTechnique(technique);

  ImageToGridSettings copyWith({
    Technique? technique,
    BeadSize? beadSize,
    int? columns,
    int? rows,
    bool clearRows = false,
    FrameFit? fit,
    int? maxColors,
    PaletteSource? paletteSource,
    BeadSeries? beadSeries,
    Set<BeadFinishGroup>? finishGroups,
    bool? dither,
    bool? detailVoting,
    bool? useMasks,
    GenerationPreset? preset,
    bool clearPreset = false,
    List<PatternStep>? steps,
    BackgroundMode? background,
    bool? outline,
    Fabric? fabric,
    bool? backstitch,
    bool? blends,
    bool? otherBrands,
    Set<String>? otherBrandsOnly,
    int? shadows,
    bool clearShadows = false,
    bool? onlyStash,
    bool? mixedStitches,
    GeneratorProfile? profile,
  }) => ImageToGridSettings(
    technique: technique ?? this.technique,
    beadSize: beadSize ?? this.beadSize,
    columns: _clampColumns(columns ?? this.columns, technique ?? this.technique, fabric ?? this.fabric),
    rows: clearRows ? null : _clampRows(rows ?? this.rows, technique ?? this.technique, fabric ?? this.fabric),
    fit: fit ?? this.fit,
    maxColors: (maxColors ?? this.maxColors).clamp(minColors, maxColorsLimit),
    paletteSource: paletteSource ?? this.paletteSource,
    beadSeries: beadSeries ?? this.beadSeries,
    finishGroups: finishGroups == null
        ? this.finishGroups
        : (finishGroups.isEmpty ? defaultFinishGroups : Set<BeadFinishGroup>.unmodifiable(finishGroups)),
    dither: dither ?? this.dither,
    detailVoting: detailVoting ?? this.detailVoting,
    useMasks: useMasks ?? this.useMasks,
    preset: clearPreset ? null : preset ?? this.preset,
    steps: steps ?? this.steps,
    background: background ?? this.background,
    outline: outline ?? this.outline,
    fabric: fabric ?? this.fabric,
    backstitch: backstitch ?? this.backstitch,
    blends: blends ?? this.blends,
    otherBrands: otherBrands ?? this.otherBrands,
    otherBrandsOnly: otherBrandsOnly == null ? this.otherBrandsOnly : Set<String>.unmodifiable(otherBrandsOnly),
    shadows: clearShadows ? null : (shadows ?? this.shadows)?.clamp(0, 100),
    onlyStash: onlyStash ?? this.onlyStash,
    mixedStitches: mixedStitches ?? this.mixedStitches,
    profile: profile ?? this.profile,
  );

  static int _clampColumns(int columns, Technique technique, Fabric fabric) {
    int max = maxColumnsOf(technique.craft);
    if (technique.craft == Craft.crossStitch) {
      max = math.min(max, fabric.cellsForCm(maxStitchWidthCm));
    }
    return columns.clamp(minColumns, max);
  }

  static int? _clampRows(int? rows, Technique technique, Fabric fabric) {
    if (rows == null) return null;
    int max = Grid.maxSide;
    if (technique.craft == Craft.crossStitch) {
      max = math.min(max, fabric.cellsForCm(maxStitchHeightCm));
    }
    return rows.clamp(minRows, max);
  }

  /// Другая канва (вышивка): ширина и высота работы в сантиметрах остаются прежними, клетки пересчитываются.
  ImageToGridSettings withFabric(Fabric value) => copyWith(
    fabric: value,
    columns: value.cellsForCm(snapCm(widthCm)),
    rows: rows == null ? null : value.cellsForCm(snapCm(heightCm)),
  );

  /// Ширина вышивки в сантиметрах, округлённая до шага [stitchCmStep].
  static double snapCm(double cm) =>
      ((cm / stitchCmStep).round() * stitchCmStep).clamp(minStitchWidthCm, maxStitchWidthCm);

  /// Число рядов, при котором схема повторяет пропорции [image]. Высота не округляется до шага [stitchCmStep]:
  /// округление искажало пропорции (на узкой вышивке 10 × 3 см превращалась в 10 × 5), а меняется должен только масштаб.
  ///
  /// Если высота задана ([rows]), она и есть число рядов; иначе считается по [image] (T88a).
  int effectiveRows(SourceImage image) =>
      rows ??
      math.min(
        Grid.maxSide,
        GridSizing.rowsForColumns(
          imageWidth: image.width,
          imageHeight: image.height,
          geometry: geometry,
          metrics: metrics,
          columns: columns,
        ),
      );

  /// Сколько цветов берёт расчёт для схемы в [rows] рядов: сколько задано, [maxColors]. У огромных схем таблица цен
  /// разреженная (`CellCosts.denseBudget`, T70), поэтому цвета больше не урезаются.
  int colorsFor(int rows) => maxColors;

  /// Материал каталога под ремесло: бисер или мулине.
  CatalogMaterial get material => craft == Craft.crossStitch ? CatalogMaterial.floss : CatalogMaterial.bead;

  /// Серия палитры: выбранная в мастере или та, что по бренду [brand] из настройки (T62).
  BeadSeries seriesFor(String brand) => beadSeries ?? BeadSeries.forBrand(brand);

  /// Нитки других брендов добираются: мулине, включено, бренд задан и нет запаса.
  bool usesOtherBrands(String brand) => craft == Craft.crossStitch && otherBrands && !onlyStash && brand.isNotEmpty;

  /// Можно ли добирать нитки бренда [other] при основном [brand] (T90): режим «Авто» пускает любой бренд, выбор — только
  /// отмеченные.
  bool allowsOtherBrand(String brand, String other) {
    if (other == brand) return true;
    if (!usesOtherBrands(brand)) return false;
    // Основной бренд в выборе не считается: если после смены основного не осталось чужих отметок, это снова «Авто».
    final Set<String> picked = otherBrandsOnly.difference(<String>{brand});
    return picked.isEmpty || picked.contains(other);
  }

  /// Подходящие под ремесло позиции [catalog]. Бисер: размер, одна серия (выбранная или по [brand]; пустой бренд —
  /// Delica) и группы отделок; позиция с неизвестной отделкой проходит (T62). Мулине: размера нет, годится любая
  /// позиция бренда [brand] (пустой — любого).
  ///
  /// С [otherBrands] (T86) к позициям бренда [brand] добавляются позиции остальных брендов мулине (все при «Авто»,
  /// иначе из [otherBrandsOnly], T90): главным остаётся [brand], а чужие нитки при выборе палитры получают штраф ([PaletteConstraint.foreignPenaltyDeltaE]).
  ///
  /// С [onlyStash] остаются только позиции из [stash] (T34). У мулине бренд тогда не сужает выбор: запас может быть
  /// из нескольких брендов, а нужны все нитки, что есть. Без [stash] при [onlyStash] запас считается пустым.
  List<CatalogColor> catalogFor(
    List<CatalogColor> catalog, {
    String brand = '',
    Set<CatalogRef> stash = const <CatalogRef>{},
  }) {
    bool inStash(CatalogColor color) => !onlyStash || stash.contains(color.ref);
    if (craft == Craft.crossStitch) {
      return <CatalogColor>[
        for (final CatalogColor color in catalog)
          if (color.material == CatalogMaterial.floss &&
              (onlyStash ? inStash(color) : (brand.isEmpty || allowsOtherBrand(brand, color.brand))))
            color,
      ];
    }
    final BeadSeries series = seriesFor(brand);
    final Set<String> finishes = BeadFinishGroup.finishesOf(finishGroups);
    return <CatalogColor>[
      for (final CatalogColor color in catalog)
        if (color.material == CatalogMaterial.bead &&
            color.brand == series.brand &&
            color.series == series.catalogSeries &&
            color.sizeCode == beadSize.sizeCode &&
            (color.finish == null || finishes.contains(color.finish)) &&
            inStash(color))
          color,
    ];
  }

  /// Запрос к конвейеру. Если каталожных цветов под размер и бренд нет, палитра выбирается свободно.
  /// Больше стольких клеток живой черновик не считается: его сетка уменьшается, а результат растягивается (T98).
  static const int draftMaxCells = 40000;

  ImageToGridRequest toRequest({
    required SourceImage image,
    List<CatalogColor> catalog = const <CatalogColor>[],
    String brand = '',
    Set<CatalogRef> stash = const <CatalogRef>{},
    Float32List? importance,
    ImageMaskSet? masks,
    int seed = 0,
    bool draft = false,
    bool measure = false,
    Uint8List? subjectMask,
    FramePlan? frame,
    int? draftMaxCells,
  }) {
    final List<CatalogColor> allowed = catalogFor(catalog, brand: brand, stash: stash);
    // Пустой запас сюда не доходит: мастер при onlyStash и пустом отборе схему не считает (T34).
    final bool useCatalog = paletteSource == PaletteSource.catalog && allowed.isNotEmpty;
    // «Плавные переходы» с предустановкой — упорядоченный дизеринг только в градиентах последним шагом (T57); без
    // предустановки остаётся путь T24 с Флойдом — Стейнбергом.
    final GenerationPreset? active = preset;
    // Лица (T54): отдельные цвета кожи и защита черт; без лиц на фото поведение прежнее.
    // Высота задана (T88a): конвейер считает внутреннюю сетку плана, поля добавляются последним шагом. Без плана
    // берётся план по самой картинке (она уже подогнана вызывающим). Без высоты путь прежний.
    final FramePlan? plan = rows == null
        ? null
        : frame ??
              FramePlanner.plan(
                sourceWidth: image.width,
                sourceHeight: image.height,
                crop: CropRect.full,
                settings: this,
              );
    final int fullColumns = plan?.innerColumns ?? columns;
    final int fullRows = plan?.innerRows ?? effectiveRows(image);
    // Живой предпросмотр большой схемы (T98): черновик считается по уменьшенной сетке тех же пропорций, а конвейер
    // растягивает его обратно до полной. Схемы не больше [draftMaxCells] клеток считаются как есть.
    final int? cap = draft ? draftMaxCells : null;
    final bool shrink = cap != null && fullColumns * fullRows > cap;
    final double shrinkBy = shrink ? math.sqrt(cap / (fullColumns * fullRows)) : 1;
    final int innerColumns = shrink ? math.max(1, (fullColumns * shrinkBy).round()) : fullColumns;
    final int innerRows = shrink ? math.max(1, (fullRows * shrinkBy).round()) : fullRows;
    final bool voting = detailVoting || (active?.detailVoting ?? false);
    final FaceGuide? faceGuide = active == null || masks == null || masks.faces.isEmpty ? null : FaceGuide(masks);
    return ImageToGridRequest(
      image: image,
      geometry: geometry,
      // Цвет канвы расчёт не меняет: метрики без него, чтобы его смена не сбрасывала кеш стадий (T58).
      metrics: craft == Craft.crossStitch ? fabric.withColor(const Rgb(255, 255, 255)) : metrics,
      columns: innerColumns,
      rows: innerRows,
      frame: plan,
      fullSize: shrink ? (columns: fullColumns, rows: fullRows) : null,
      maxColors: colorsFor(innerRows),
      constraint: useCatalog
          ? PaletteConstraint.catalog(
              allowed,
              material: material,
              finishes: craft == Craft.crossStitch ? const <String>{} : BeadFinishGroup.finishesOf(finishGroups),
              preferredBrand: usesOtherBrands(brand) ? brand : null,
              foreignPenaltyDeltaE: profile.foreignPenaltyDeltaE,
            )
          : const PaletteConstraint.free(),
      importance: importance,
      dither: dither && active == null,
      seed: seed,
      prefilter: active?.prefilter,
      paletteBuilder: active == null
          ? null
          : faceGuide == null
          ? (draft ? draftPaletteBuilder : const AccentPaletteBuilder())
          : (draft ? draftFacePaletteBuilder : const FaceAwarePaletteBuilder()),
      labeler: active == null ? null : (voting ? const DetailCellLabeler() : const VotingCellLabeler()),
      smoother: active?.smoother,
      refillFreedColors: active?.refillFreedColors ?? false,
      faces: faceGuide,
      draft: draft,
      measure: measure,
      steps: <PatternStep>[
        ...?active?.stepsFor(columns: innerColumns, voting: voting),
        if (faceGuide != null) const FaceFeatureStep(),
        ...steps,
        if (dither && active != null) const OrderedDitherStep(),
      ],
      subjectMask: subjectMask,
      background: background,
      // Обводка одной бусиной — для бисера; у вышивки контуры — бэкстич (T49).
      outline: outline && craft == Craft.beading,
      suggestBlends: craft == Craft.crossStitch,
      applyBlends: craft == Craft.crossStitch && blends && useCatalog,
      // Контуры строятся по рабочей картинке пиксельного пути: без предустановки их нет.
      backstitch: craft == Craft.crossStitch && backstitch && active != null,
      // Полукресты поверх крестов шьют только на обычном кресте: у гобелена стежки и так неполные.
      overlays: technique == Technique.crossStitch && mixedStitches,
      // Глубокие тени поднимаются только у вышивки с палитрой из каталога: нитки в тёмных тонах редки (T87).
      liftShadows: craft == Craft.crossStitch && useCatalog,
      shadows: shadows,
      profile: profile,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    technique,
    beadSize,
    columns,
    rows,
    fit,
    maxColors,
    paletteSource,
    beadSeries,
    finishGroups,
    dither,
    detailVoting,
    useMasks,
    preset,
    steps,
    background,
    outline,
    fabric,
    backstitch,
    blends,
    otherBrands,
    otherBrandsOnly,
    shadows,
    onlyStash,
    mixedStitches,
    profile,
  ];
}
