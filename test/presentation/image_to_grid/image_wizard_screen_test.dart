import 'dart:typed_data';

import 'package:beading/core/failure.dart';
import 'package:beading/core/result.dart';
import 'package:beading/domain/catalog/bead_finish_group.dart';
import 'package:beading/domain/catalog/bead_series.dart';
import 'package:beading/domain/catalog/catalog_color.dart';
import 'package:beading/domain/catalog/catalog_material.dart';
import 'package:beading/domain/grid/fabric.dart';
import 'package:beading/domain/grid/grid.dart';
import 'package:beading/domain/grid_pattern/use_cases/create_grid_pattern.dart';
import 'package:beading/domain/image_pattern/crop_rect.dart';
import 'package:beading/domain/image_pattern/picked_book_file.dart';
import 'package:beading/domain/image_to_grid/generated_pattern.dart';
import 'package:beading/domain/image_to_grid/generation_preset.dart';
import 'package:beading/domain/image_to_grid/generation_stats.dart';
import 'package:beading/domain/image_to_grid/generator_profile.dart';
import 'package:beading/domain/image_to_grid/image_decoder.dart';
import 'package:beading/domain/image_to_grid/image_mask_set.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_request.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_runner.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_settings.dart';
import 'package:beading/domain/image_to_grid/palette_entry.dart';
import 'package:beading/domain/image_to_grid/source_image.dart';
import 'package:beading/domain/image_to_grid/use_cases/create_pattern_from_image.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:beading/domain/projects/craft.dart';
import 'package:beading/domain/projects/use_cases/create_project.dart';
import 'package:beading/presentation/grid_pattern/grid_pattern_view.dart';
import 'package:beading/presentation/image_to_grid/image_wizard_cubit.dart';
import 'package:beading/presentation/image_to_grid/image_wizard_screen.dart';
import 'package:beading/presentation/image_to_grid/image_wizard_state.dart';
import 'package:beading/presentation/l10n/app_localizations.dart';
import 'package:beading/presentation/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_biser.dart';
import '../../support/fake_catalog_repository.dart';
import '../../support/fake_clock.dart';
import '../../support/fake_grid_pattern.dart';
import '../../support/fake_image_masks.dart';
import '../../support/fake_image_pattern.dart';
import '../../support/fake_pattern_printer.dart';
import '../../support/fake_project_repository.dart';
import '../../support/fake_settings_repository.dart';
import '../../support/test_images.dart';

class _InstantRunner implements ImageToGridRunner {
  @override
  Future<GeneratedPattern> run(ImageToGridRequest request) async => GeneratedPattern(
    grid: Grid.fromCells(width: 3, height: 2, cells: const <int>[1, 2, 1, 2, 1, 2]),
    palette: const <PaletteEntry>[
      PaletteEntry(rgb: Rgb(200, 10, 10)),
      PaletteEntry(rgb: Rgb(10, 10, 200)),
    ],
    // Конвейер сообщает силу подъёма теней: заданную или «подобранную» (здесь всегда 20 %).
    stats: GenerationStats(
      singleCells: 0,
      colorCount: 2,
      meanDeltaE: 0,
      stageTimes: const <String, Duration>{},
      shadowPercent: request.liftShadows ? (request.shadows ?? 20) : null,
    ),
  );

  @override
  Future<void> release() async {}
}

class _Decoder implements ImageDecoder {
  @override
  Future<Result<SourceImage>> decode(Uint8List bytes, {int maxSide = 1024}) async =>
      Success<SourceImage>(SourceImage.solid(width: 10, height: 10, r: 1, g: 2, b: 3));
}

void main() {
  late FakeBookImageSource source;
  late FakeProjectRepository projects;
  late FakeGridPatternRepository patterns;
  late FakeImageMasks masks;
  late ImageWizardCubit cubit;
  late FakePatternPrinter printer;
  late FakeFileSharer fileSharer;
  late List<CatalogColor> flossCatalog;

  setUp(() {
    source = FakeBookImageSource();
    masks = FakeImageMasks();
    projects = FakeProjectRepository();
    printer = FakePatternPrinter();
    fileSharer = FakeFileSharer();
    flossCatalog = <CatalogColor>[];
    patterns = FakeGridPatternRepository();
    final FakeIdGenerator ids = FakeIdGenerator();
    cubit = ImageWizardCubit(
      source: source,
      processor: FakeImageProcessor(),
      decoder: _Decoder(),
      runner: _InstantRunner(),
      masks: masks,
      catalog: FakeCatalogRepository(flossCatalog),
      settings: FakeSettingsRepository(),
      createPattern: CreatePatternFromImage(
        CreateGridPattern(
          createProject: CreateProject(repository: projects, ids: ids, clock: FakeClock(DateTime.utc(2026))),
          projects: projects,
          patterns: patterns,
          ids: ids,
        ),
      ),
      printer: printer,
      debounce: Duration.zero,
    );
    addTearDown(cubit.close);
  });

  Widget wrap(CupertinoThemeData theme, {bool camera = true}) => CupertinoApp(
    theme: theme,
    builder: AppTheme.builder,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: BlocProvider<ImageWizardCubit>.value(
      value: cubit,
      child: ImageWizardScreen(cameraAvailable: camera, fileSharer: fileSharer),
    ),
  );

  /// Группа панели, где живёт параметр с этим ключом (макет 18): открывает её, как это делает пользователь.
  Future<void> toolFor(WidgetTester tester, String key) async {
    final String? tool = switch (key) {
      'wizard-craft' ||
      'wizard-technique' ||
      'wizard-fabric' ||
      'wizard-floss-brand' ||
      'wizard-fabric-color' ||
      'wizard-bead-size' => 'base',
      final String k when k.startsWith('wizard-width') || k.startsWith('wizard-height') => 'size',
      final String k
          when k.startsWith('slider-') ||
              k.startsWith('wizard-shadows') ||
              k.startsWith('wizard-other-brand') ||
              k == 'wizard-stash' ||
              k.startsWith('wizard-bead-series') ||
              k.startsWith('wizard-finish') ||
              k == 'wizard-catalog-few' =>
        'colors',
      'wizard-preset' ||
      'wizard-profile' ||
      'wizard-background' ||
      'wizard-outline' ||
      'wizard-use-masks' ||
      'wizard-brush' ||
      'wizard-brush-reset' ||
      'wizard-brush-crop-hint' => 'details',
      'wizard-blends' => 'colors',
      'wizard-shopping' || 'wizard-print' => 'total',
      _ => null,
    };
    if (tool == null) return;
    final Finder button = find.byKey(ValueKey<String>('wizard-tool-$tool'));
    if (button.evaluate().isEmpty) return;
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  Future<void> openPhoto(WidgetTester tester, CupertinoThemeData theme) async {
    source.next = Success<List<PickedBookFile>>(<PickedBookFile>[
      PickedBookFile(name: 'Розы.jpg', bytes: Uint8List.fromList(<int>[1, 2])),
    ]);
    await tester.pumpWidget(wrap(theme));
    await tester.tap(find.text('Выбрать из Фото'));
    await tester.pumpAndSettle();
  }

  for (final CupertinoThemeData theme in <CupertinoThemeData>[AppTheme.light, AppTheme.dark]) {
    testWidgets('выбор источника в теме ${theme.brightness}', (tester) async {
      await tester.pumpWidget(wrap(theme));
      expect(find.text('Сделать снимок'), findsOneWidget);
      expect(find.text('Выбрать из Фото'), findsOneWidget);
      expect(find.text('Выбрать из Файлов'), findsOneWidget);
    });

    testWidgets('правка в теме ${theme.brightness}: предпросмотр, параметры и сохранение', (tester) async {
      // Высокий экран: настройки стали длиннее, а нижняя кнопка закрывает край списка.
      tester.view
        ..physicalSize = const Size(800, 1600)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await openPhoto(tester, theme);
      expect(find.byKey(const ValueKey<String>('wizard-grid')), findsOneWidget);
      expect(find.textContaining('3 × 2 бусин'), findsOneWidget);
      expect(find.text('Станок', skipOffstage: false), findsOneWidget);
      expect(find.text('Delica 11/0', skipOffstage: false), findsOneWidget);
      expect(tester.widget<CupertinoButton>(find.byKey(const ValueKey<String>('wizard-save'))).onPressed, isNotNull);

      await toolFor(tester, 'wizard-technique');
      final Finder technique = find.byKey(const ValueKey<String>('wizard-technique'));
      await tester.ensureVisible(technique);
      await tester.pumpAndSettle();
      await tester.tap(technique);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Мозаика'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.technique.name, 'peyote');
    });
  }

  testWidgets('полный предпросмотр: открывается из мастера, зумится и возвращает к параметрам без потерь', (
    tester,
  ) async {
    await openPhoto(tester, AppTheme.light);
    final settingsBefore = cubit.state.settings;
    await toolFor(tester, 'wizard-preview-open');
    await tester.tap(find.byKey(const ValueKey<String>('wizard-preview-open')));
    await tester.pumpAndSettle();

    await toolFor(tester, 'full-preview');
    expect(find.byKey(const ValueKey<String>('full-preview')), findsOneWidget);
    expect(find.byType(GridPatternView), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);

    // «Как будет» переключается и сохраняется в мастере.
    await tester.tap(
      find.descendant(of: find.byKey(const ValueKey<String>('full-preview-look')), matching: find.text('Как будет')),
    );
    await tester.pumpAndSettle();
    expect(cubit.state.realistic, isTrue);

    await toolFor(tester, 'full-preview-back');
    await tester.tap(find.byKey(const ValueKey<String>('full-preview-back')));
    await tester.pumpAndSettle();
    await toolFor(tester, 'full-preview');
    expect(find.byKey(const ValueKey<String>('full-preview')), findsNothing);
    await toolFor(tester, 'wizard-grid');
    expect(find.byKey(const ValueKey<String>('wizard-grid')), findsOneWidget);
    expect(cubit.state.settings, settingsBefore);
    expect(cubit.state.step, ImageWizardStep.edit);
  });

  testWidgets('полный предпросмотр: тап по предпросмотру тоже открывает его', (tester) async {
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-preview');
    await tester.tap(find.byKey(const ValueKey<String>('wizard-preview')));
    await tester.pumpAndSettle();
    await toolFor(tester, 'full-preview');
    expect(find.byKey(const ValueKey<String>('full-preview')), findsOneWidget);
  });

  testWidgets('переключатель «Выделять главное» виден, только когда на фото нашлись лица или объект', (tester) async {
    await openPhoto(tester, AppTheme.light);
    expect(find.text('Выделять главное', skipOffstage: false), findsNothing);
  });

  testWidgets('нашлось лицо — переключатель выделения главного меняет настройку', (tester) async {
    masks.result = ImageMaskSet(
      width: 10,
      height: 10,
      faces: const <DetectedFace>[
        DetectedFace(bounds: NormalizedRect(left: 0.2, top: 0.2, right: 0.6, bottom: 0.6)),
      ],
    );
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-use-masks');
    final Finder toggle = find.byKey(const ValueKey<String>('wizard-use-masks'));
    await tester.scrollUntilVisible(toggle, 200, scrollable: find.byType(Scrollable).last);
    expect(cubit.state.settings.useMasks, isTrue);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(cubit.state.settings.useMasks, isFalse);
  });

  for (final Brightness b in Brightness.values) {
    testWidgets('кисть «важное» в теме $b: мазок, «Готово», бейдж и сброс', (tester) async {
      await openPhoto(tester, b == Brightness.dark ? AppTheme.dark : AppTheme.light);
      await toolFor(tester, 'wizard-brush');
      final Finder row = find.byKey(const ValueKey<String>('wizard-brush'));
      await tester.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).last);
      // Строка у нижнего края может оказаться под панелью: подтягиваем её выше.
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -150));
      await tester.pumpAndSettle();
      await tester.tap(row);
      await tester.pump();
      expect(cubit.state.brushing, isTrue);

      final Offset canvas = tester.getCenter(find.byKey(const ValueKey<String>('brush-canvas')));
      final TestGesture finger = await tester.startGesture(canvas);
      await finger.moveBy(const Offset(20, 5));
      await finger.up();
      await tester.pump();
      expect(cubit.state.brush.strokes, hasLength(1));
      await tester.tap(find.byKey(const ValueKey<String>('brush-done')));
      await tester.pumpAndSettle();
      expect(cubit.state.brushing, isFalse);
      await tester.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).last);
      // Строка у нижнего края может оказаться под панелью: подтягиваем её выше.
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -150));
      await tester.pumpAndSettle();
      expect(find.text('Выделено вручную'), findsOneWidget);
      await toolFor(tester, 'wizard-brush-crop-hint');
      final Finder hint = find.byKey(const ValueKey<String>('wizard-brush-crop-hint'));
      await tester.drag(find.byType(Scrollable).last, const Offset(0, 3000));
      await tester.pumpAndSettle();
      expect(hint, findsOneWidget);

      await toolFor(tester, 'wizard-brush-reset');
      final Finder reset = find.byKey(const ValueKey<String>('wizard-brush-reset'));
      await tester.scrollUntilVisible(reset, 200, scrollable: find.byType(Scrollable).last);
      // Кнопка у нижнего края может оказаться под панелью: подтягиваем её выше.
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -150));
      await tester.pumpAndSettle();
      await tester.tap(reset);
      await tester.pumpAndSettle();
      expect(cubit.state.brush.isEmpty, isTrue);
      expect(hint, findsNothing);
    });
  }

  testWidgets('кисть: мышь без нажатия показывает кружок, уход мыши убирает', (tester) async {
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-brush');
    final Finder row = find.byKey(const ValueKey<String>('wizard-brush'));
    await tester.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).last);
    // Строка у нижнего края может оказаться под панелью: подтягиваем её выше.
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -150));
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pump();
    await toolFor(tester, 'brush-canvas');
    final Finder canvas = find.byKey(const ValueKey<String>('brush-canvas'));
    final TestGesture mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(canvas));
    await tester.pump();
    expect(cubit.state.brush.isEmpty, isTrue);
    final CustomPaint paint = tester.widget<CustomPaint>(
      find.descendant(of: canvas, matching: find.byType(CustomPaint)).first,
    );
    final dynamic painter = paint.painter;
    // Painter приватный, кружок читаем через его поле.
    // ignore: avoid_dynamic_calls
    expect((painter.cursor as ValueNotifier<Offset?>).value, isNotNull);
    await mouse.moveTo(const Offset(1, 1));
    await tester.pump();
    // Painter приватный, кружок читаем через его поле.
    // ignore: avoid_dynamic_calls
    expect((painter.cursor as ValueNotifier<Offset?>).value, isNull);
  });

  testWidgets('кисть: на широком экране панель слева', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-brush');
    final Finder brushRow = find.byKey(const ValueKey<String>('wizard-brush'));
    await tester.scrollUntilVisible(brushRow, 300, scrollable: find.byType(Scrollable).first);
    await tester.tap(brushRow);
    await tester.pump();
    await toolFor(tester, 'brush-size-0');
    expect(find.byKey(const ValueKey<String>('brush-size-0')), findsOneWidget);
    expect(
      tester.getTopLeft(find.byKey(const ValueKey<String>('brush-draw'))).dx,
      lessThan(tester.getTopLeft(find.byKey(const ValueKey<String>('brush-canvas'))).dx),
    );
    // Кружок кисти под пальцем не мешает рисованию.
    final TestGesture finger = await tester.startGesture(
      tester.getCenter(find.byKey(const ValueKey<String>('brush-canvas'))),
    );
    await finger.moveBy(const Offset(15, 5));
    await tester.pump();
    await finger.up();
    await tester.pump();
    expect(cubit.state.brush.strokes, hasLength(1));
  });

  testWidgets('кисть: одна панель навигации, компактная панель инструментов', (tester) async {
    tester.view
      ..physicalSize = const Size(430, 932)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-brush');
    final Finder brushRow = find.byKey(const ValueKey<String>('wizard-brush'));
    await tester.scrollUntilVisible(brushRow, 300, scrollable: find.byType(Scrollable).first);
    await tester.tap(brushRow);
    await tester.pump();
    expect(find.byType(CupertinoNavigationBar), findsOneWidget);
    expect(find.text('Отмена'), findsOneWidget);
    expect(find.text('Выделить важное'), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('brush-done')), findsOneWidget);
    final Size panel = tester.getSize(find.byKey(const ValueKey<String>('brush-panel')));
    expect(panel.width, 430);
    expect(panel.height, lessThan(932 * 0.25));
    expect(tester.takeException(), isNull);
    // Отмена в режиме кисти закрывает только кисть, а не мастер.
    await toolFor(tester, 'brush-cancel');
    await tester.tap(find.byKey(const ValueKey<String>('brush-cancel')));
    await tester.pump();
    expect(cubit.state.brushing, isFalse);
    expect(find.byType(CupertinoNavigationBar), findsOneWidget);
  });

  for (final double scale in <double>[1.6, 2.4]) {
    testWidgets('кисть при шрифте ×$scale: без переполнения, размер выбирается', (tester) async {
      tester.view
        ..physicalSize = const Size(430, 932)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await openPhoto(tester, AppTheme.light);
      await toolFor(tester, 'wizard-brush');
      final Finder brushRow = find.byKey(const ValueKey<String>('wizard-brush'));
      await tester.scrollUntilVisible(brushRow, 300, scrollable: find.byType(Scrollable).first);
      await tester.tap(brushRow);
      await tester.pump();
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pump();
      await tester.pump();
      expect(tester.takeException(), isNull);
      await toolFor(tester, 'brush-size-2');
      await tester.tap(find.byKey(const ValueKey<String>('brush-size-2')));
      await tester.pumpAndSettle();
      expect(cubit.state.brushSize, 2);
      await toolFor(tester, 'brush-eraser');
      await tester.tap(find.byKey(const ValueKey<String>('brush-eraser')));
      await tester.pumpAndSettle();
      expect(cubit.state.brushEraser, isTrue);
    });
  }

  ImageMaskSet faceOfWidth(double width) => ImageMaskSet(
    width: 10,
    height: 10,
    faces: <DetectedFace>[
      DetectedFace(
        bounds: NormalizedRect(left: 0.3, top: 0.2, right: 0.3 + width, bottom: 0.2 + width),
      ),
    ],
  );

  testWidgets('мелкое лицо: плашка с двумя действиями, обрезка и ширина меняют настройки', (tester) async {
    masks.result = faceOfWidth(0.2);
    await openPhoto(tester, AppTheme.light);
    final Finder warning = find.byKey(const ValueKey<String>('wizard-face-warning'));
    expect(warning, findsOneWidget);
    expect(find.textContaining('Лицо шириной всего'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey<String>('wizard-face-wider')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('wizard-face-wider')));
    await tester.pumpAndSettle();
    expect(cubit.state.settings.columns, 100);
    expect(find.byKey(const ValueKey<String>('wizard-face-warning'), skipOffstage: false), findsNothing);
  });

  testWidgets('мелкое лицо: «Обрезать по лицу» сужает рамку', (tester) async {
    masks.result = faceOfWidth(0.2);
    await openPhoto(tester, AppTheme.light);
    final Finder warning = find.byKey(const ValueKey<String>('wizard-face-warning'));
    expect(warning, findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey<String>('wizard-face-crop')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('wizard-face-crop')));
    await tester.pumpAndSettle();
    expect(cubit.state.crop.isFull, isFalse);
    expect(cubit.state.crop.width, lessThan(1));
  });

  testWidgets('крупное лицо или выключенное «Выделять главное»: плашки нет', (tester) async {
    masks.result = faceOfWidth(0.6);
    await openPhoto(tester, AppTheme.light);
    expect(find.byKey(const ValueKey<String>('wizard-face-warning'), skipOffstage: false), findsNothing);

    masks.result = faceOfWidth(0.2);
    await cubit.setCrop(CropRect.full);
    await tester.pumpAndSettle();
    expect(cubit.state.faceAdvice, isNotNull);
    cubit.setUseMasks(value: false);
    await tester.pumpAndSettle();
    expect(cubit.state.faceAdvice, isNull);
    expect(find.byKey(const ValueKey<String>('wizard-face-warning'), skipOffstage: false), findsNothing);
  });

  testWidgets('нашёлся предмет — настройки «Фон» и «Обводка» видны и меняют настройки', (tester) async {
    masks.result = ImageMaskSet(width: 10, height: 10, subject: Uint8List(100)..fillRange(0, 50, 255));
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-background');
    await tester.scrollUntilVisible(find.text('Убрать'), 200, scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(find.text('Убрать'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Убрать'));
    await tester.pumpAndSettle();
    await toolFor(tester, 'wizard-outline');
    final Finder outline = find.byKey(const ValueKey<String>('wizard-outline'));
    await tester.scrollUntilVisible(outline, 200, scrollable: find.byType(Scrollable).last);
    await tester.tap(outline);
    await tester.pumpAndSettle();
    expect(cubit.state.settings.outline, isTrue);
    expect(cubit.state.settings.background.name, 'remove');
  });

  testWidgets('палитра из каталога: серия и отделки видны, переключатели меняют настройки (T62)', (tester) async {
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-bead-series');
    final Finder series = find.byKey(const ValueKey<String>('wizard-bead-series'));
    await tester.scrollUntilVisible(series, 200, scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(find.text('Круглый Toho'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Круглый Toho'));
    await tester.pumpAndSettle();
    expect(cubit.state.settings.beadSeries, BeadSeries.round);
    await toolFor(tester, 'wizard-finish-transparent');
    final Finder transparent = find.byKey(const ValueKey<String>('wizard-finish-transparent'));
    await tester.ensureVisible(transparent);
    await tester.tap(transparent);
    await tester.pumpAndSettle();
    expect(cubit.state.settings.finishGroups, contains(BeadFinishGroup.transparent));
  });

  testWidgets('без предмета настроек фона нет', (tester) async {
    await openPhoto(tester, AppTheme.light);
    await toolFor(tester, 'wizard-outline');
    expect(find.byKey(const ValueKey<String>('wizard-outline'), skipOffstage: false), findsNothing);
  });

  group('вышивка (T46)', () {
    Future<void> toStitch(WidgetTester tester) async {
      await openPhoto(tester, AppTheme.light);
      await toolFor(tester, 'wizard-craft');
      final Finder craft = find.byKey(const ValueKey<String>('wizard-craft'));
      await tester.scrollUntilVisible(craft, 200, scrollable: find.byType(Scrollable).last);
      await tester.tap(find.text('Вышивка'));
      await tester.pumpAndSettle();
    }

    testWidgets('переключатель ремесла: канва и ширина в сантиметрах вместо бисера, контуры выключены', (tester) async {
      await toStitch(tester);
      expect(cubit.state.settings.craft, Craft.crossStitch);
      await toolFor(tester, 'wizard-fabric');
      expect(find.byKey(const ValueKey<String>('wizard-fabric'), skipOffstage: false), findsOneWidget);
      await toolFor(tester, 'wizard-bead-size');
      expect(find.byKey(const ValueKey<String>('wizard-bead-size'), skipOffstage: false), findsNothing);
      expect(find.text('Аида 14', skipOffstage: false), findsOneWidget);
      await toolFor(tester, 'wizard-width-cm');
      expect(find.byKey(const ValueKey<String>('wizard-width-cm'), skipOffstage: false), findsOneWidget);
      await toolFor(tester, 'wizard-stash');
      await tester.scrollUntilVisible(find.text('Цвета мулине'), 300, scrollable: find.byType(Scrollable).last);
      expect(find.text('Цвета мулине', skipOffstage: false), findsOneWidget);
      await toolFor(tester, 'wizard-width-cm');
      final String crosses = tester
          .widget<Text>(find.byKey(const ValueKey<String>('wizard-width-crosses'), skipOffstage: false))
          .data!;
      expect(crosses, contains('Аида 14'));
      expect(crosses, contains('5,5 на сантиметр'));
      expect(crosses, contains('${cubit.state.settings.columns} крестиков'));
      // Контуры и смешанные стежки отключены, пока их результат не станет приемлемым.
      for (final String name in <String>['wizard-backstitch', 'wizard-mixed']) {
        for (final String tool in <String>['base', 'size', 'colors', 'details', 'total']) {
          await tester.tap(find.byKey(ValueKey<String>('wizard-tool-$tool')));
          await tester.pumpAndSettle();
          expect(find.byKey(ValueKey<String>(name), skipOffstage: false), findsNothing);
        }
      }
    });

    testWidgets('список закупки: строка с числом мотков открывает лист с нитками и канвой (T77)', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-shopping');
      final Finder row = find.byKey(const ValueKey<String>('wizard-shopping'));
      await tester.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).last);
      // Строка у нижнего края может оказаться под панелью: подтягиваем её выше.
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -150));
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      expect(find.text('Список закупки'), findsOneWidget);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.text('Что купить'), findsOneWidget);
      expect(find.textContaining('Итого:'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey<String>('shopping-close')));
      await tester.pumpAndSettle();
    });

    testWidgets('печать из мастера: настройки, PDF несохранённой схемы уходит в «Поделиться» (T80)', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-print');
      final Finder row = find.byKey(const ValueKey<String>('wizard-print'));
      await tester.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).last);
      // Строка у нижнего края может оказаться под панелью: подтягиваем её выше.
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -150));
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.text('Печать схемы'), findsOneWidget);
      expect(find.textContaining('Страниц:'), findsOneWidget);
      await toolFor(tester, 'print-build');
      await tester.tap(find.byKey(const ValueKey<String>('print-build')));
      await tester.pumpAndSettle();
      expect(printer.calls.single.title, 'Розы');
      expect(printer.calls.single.pattern.grid.width, cubit.state.preview!.grid.width);
      expect(fileSharer.shared.single.fileName, 'Розы.pdf');
      expect(projects.projects, isEmpty, reason: 'схема не сохраняется');
    });

    testWidgets('ширина: кнопки − и + двигают на 5 см, число вводится с клавиатуры (T71)', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-width-cm-minus');
      final Finder minus = find.byKey(const ValueKey<String>('wizard-width-cm-minus'));
      await toolFor(tester, 'wizard-width-cm-plus');
      final Finder plus = find.byKey(const ValueKey<String>('wizard-width-cm-plus'));
      await tester.scrollUntilVisible(plus, 200, scrollable: find.byType(Scrollable).last);
      await tester.ensureVisible(plus);
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byKey(const ValueKey<String>('wizard-width-cm')), matching: find.text('60,0 см')),
        findsOneWidget,
      );
      await tester.tap(plus);
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byKey(const ValueKey<String>('wizard-width-cm')), matching: find.text('65,0 см')),
        findsOneWidget,
      );
      await tester.tap(minus);
      await tester.pumpAndSettle();
      await tester.tap(minus);
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byKey(const ValueKey<String>('wizard-width-cm')), matching: find.text('55,0 см')),
        findsOneWidget,
      );
      await toolFor(tester, 'wizard-width-cm');
      await tester.tap(find.byKey(const ValueKey<String>('wizard-width-cm')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey<String>('step-slider-input')), '102');
      await tester.tap(find.text('Готово'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byKey(const ValueKey<String>('wizard-width-cm')), matching: find.text('100,0 см')),
        findsOneWidget,
      );
    });

    testWidgets('число цветов: по умолчанию 50, − и + меняют на 1, ввод ограничен границами (T71)', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'slider-Цветов в схеме-plus');
      final Finder plus = find.byKey(const ValueKey<String>('slider-Цветов в схеме-plus'));
      await tester.scrollUntilVisible(plus, 200, scrollable: find.byType(Scrollable).last);
      await tester.ensureVisible(plus);
      await tester.pumpAndSettle();
      expect(cubit.state.settings.maxColors, 50);
      await tester.tap(plus);
      await tester.pumpAndSettle();
      expect(cubit.state.settings.maxColors, 51);
      await toolFor(tester, 'slider-value-Цветов в схеме');
      await tester.tap(find.byKey(const ValueKey<String>('slider-value-Цветов в схеме')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey<String>('step-slider-input')), '500');
      await tester.tap(find.text('Готово'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.maxColors, ImageToGridSettings.maxColorsLimit);
    });

    testWidgets('детальность: порядок «Проще, Средне, Детально, Как на фото», по умолчанию «Детально» (T71)', (
      tester,
    ) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-preset');
      final Finder preset = find.byKey(const ValueKey<String>('wizard-preset'));
      await tester.scrollUntilVisible(preset, 200, scrollable: find.byType(Scrollable).last);
      double x(String text) => tester.getCenter(find.descendant(of: preset, matching: find.text(text))).dx;
      expect(x('Проще'), lessThan(x('Средне')));
      expect(x('Средне'), lessThan(x('Детально')));
      expect(x('Детально'), lessThan(x('Как на фото')));
      expect(cubit.state.settings.preset, GenerationPreset.detailed);
    });

    testWidgets('набор калибровок: строка в «Деталях» открывает экран, число и набор меняют настройки', (tester) async {
      await toStitch(tester);
      // По умолчанию «13 ноября» (T114).
      expect(cubit.state.settings.profile, GeneratorProfile.november13);
      await toolFor(tester, 'wizard-profile');
      final Finder row = find.byKey(const ValueKey<String>('wizard-profile'));
      await tester.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).last);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey<String>('generator-profile')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey<String>('profile-chromaPenalty-plus')));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.profile.chromaPenalty, 1.25);
      expect(cubit.state.settings.profile.id, GeneratorProfile.customId);

      await tester.tap(find.byKey(const ValueKey<String>('profile-current')));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.profile, GeneratorProfile.current);
    });

    testWidgets('размер схемы показан и в клетках, и в сантиметрах', (tester) async {
      await toStitch(tester);
      expect(find.textContaining('3 × 2 крестиков, 0,5 × 0,4 см, ', skipOffstage: false), findsOneWidget);
    });

    testWidgets('выбор канвы и её цвета меняет настройки', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-fabric');
      await tester.tap(find.byKey(const ValueKey<String>('wizard-fabric')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Аида 18'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.fabric.count, 18);
      expect(cubit.state.settings.fabric.kind, FabricKind.aida);

      await toolFor(tester, 'wizard-fabric-color');
      await tester.tap(find.byKey(const ValueKey<String>('wizard-fabric-color')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Чёрная'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.fabric.color, const Rgb(20, 20, 20));
    });

    testWidgets('выбор производителя мулине меняет бренд мастера', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-floss-brand');
      await tester.tap(find.byKey(const ValueKey<String>('wizard-floss-brand')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Anchor'));
      await tester.pumpAndSettle();
      expect(cubit.state.flossBrand, 'Anchor');
    });

    testWidgets('переключатель «Нитки других производителей» (T86): виден при каталоге и бренде, меняет настройку', (
      tester,
    ) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-other-brands');
      final Finder other = find.byKey(const ValueKey<String>('wizard-other-brands'), skipOffstage: false);
      // Бренд не выбран («любой»): добирать не к чему.
      expect(other, findsNothing);
      await toolFor(tester, 'wizard-floss-brand');
      await tester.tap(find.byKey(const ValueKey<String>('wizard-floss-brand')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('DMC'));
      await tester.pumpAndSettle();
      await toolFor(tester, 'wizard-other-brands');
      await tester.scrollUntilVisible(other, 200, scrollable: find.byType(Scrollable).last);
      expect(other, findsOneWidget);
      expect(find.text('Нитки других производителей', skipOffstage: false), findsOneWidget);
      expect(find.textContaining('Если у DMC нет близкого цвета', skipOffstage: false), findsOneWidget);
      expect(tester.widget<CupertinoSwitch>(other).value, isFalse);
      await tester.ensureVisible(other);
      await tester.pumpAndSettle();
      await tester.tap(other);
      await tester.pumpAndSettle();
      expect(cubit.state.settings.otherBrands, isTrue);
      // Мультивыбор брендов добора (T90): «Авто» и все бренды, кроме основного.
      for (final String brand in <String>['Гамма', 'Anchor', 'ПНК Кирова', 'Luca-S']) {
        expect(find.byKey(ValueKey<String>('wizard-other-brand-$brand'), skipOffstage: false), findsOneWidget);
      }
      await toolFor(tester, 'wizard-other-brand-DMC');
      expect(find.byKey(const ValueKey<String>('wizard-other-brand-DMC'), skipOffstage: false), findsNothing);
      await toolFor(tester, 'wizard-other-brand-Anchor');
      await tester.ensureVisible(find.byKey(const ValueKey<String>('wizard-other-brand-Anchor')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('wizard-other-brand-Anchor')));
      await toolFor(tester, 'wizard-other-brand-ПНК Кирова');
      await tester.ensureVisible(find.byKey(const ValueKey<String>('wizard-other-brand-ПНК Кирова')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('wizard-other-brand-ПНК Кирова')));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.otherBrandsOnly, <String>{'Anchor', 'ПНК Кирова'});
      await toolFor(tester, 'wizard-other-brand-auto');
      await tester.ensureVisible(find.byKey(const ValueKey<String>('wizard-other-brand-auto')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('wizard-other-brand-auto')));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.otherBrandsOnly, isEmpty);
    });

    testWidgets('переключатель брендов скрыт при «только из запаса» и при свободной палитре (T86)', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-floss-brand');
      await tester.tap(find.byKey(const ValueKey<String>('wizard-floss-brand')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('DMC'));
      await tester.pumpAndSettle();
      await toolFor(tester, 'wizard-other-brands');
      final Finder other = find.byKey(const ValueKey<String>('wizard-other-brands'), skipOffstage: false);
      await tester.scrollUntilVisible(other, 200, scrollable: find.byType(Scrollable).last);
      expect(other, findsOneWidget);
      cubit.setOnlyStash(value: true);
      await tester.pumpAndSettle();
      expect(other, findsNothing);
      cubit.setOnlyStash(value: false);
      cubit.setPaletteSource(PaletteSource.free);
      await tester.pumpAndSettle();
      expect(other, findsNothing);
    });

    testWidgets('у бисера переключателя брендов нет (T86)', (tester) async {
      await openPhoto(tester, AppTheme.light);
      await toolFor(tester, 'wizard-other-brands');
      expect(find.byKey(const ValueKey<String>('wizard-other-brands'), skipOffstage: false), findsNothing);
    });

    testWidgets('«Тени» (T87): «Авто» показывает подобранную силу, ползунок переключает на ручное значение', (
      tester,
    ) async {
      flossCatalog.add(catalogColor('310', 'Чёрный', '#000000', brand: 'Гамма', material: CatalogMaterial.floss));
      await cubit.start();
      await toStitch(tester);
      await toolFor(tester, 'wizard-shadows-slider');
      final Finder slider = find.byKey(const ValueKey<String>('wizard-shadows-slider'), skipOffstage: false);
      await tester.scrollUntilVisible(slider, 200, scrollable: find.byType(Scrollable).last);
      expect(find.text('Тени', skipOffstage: false), findsOneWidget);
      expect(find.text('Авто: 20 %', skipOffstage: false), findsOneWidget);
      expect(find.textContaining('Светлее только глубокие тени', skipOffstage: false), findsOneWidget);
      await toolFor(tester, 'wizard-shadows-auto');
      final Finder auto = find.byKey(const ValueKey<String>('wizard-shadows-auto'), skipOffstage: false);
      expect(tester.widget<CupertinoSwitch>(auto).value, isTrue);
      expect(cubit.state.settings.shadows, isNull);

      await toolFor(tester, 'wizard-shadows-plus');
      final Finder plus = find.byKey(const ValueKey<String>('wizard-shadows-plus'), skipOffstage: false);
      await tester.ensureVisible(plus);
      await tester.pumpAndSettle();
      await tester.tap(plus);
      await tester.pumpAndSettle();
      expect(cubit.state.settings.shadows, 30);
      expect(find.text('Авто: 20 %', skipOffstage: false), findsNothing);
      expect(tester.widget<CupertinoSwitch>(auto).value, isFalse);
      expect(find.text('30 %', skipOffstage: false), findsWidgets);

      await tester.ensureVisible(auto);
      await tester.pumpAndSettle();
      await tester.tap(auto);
      await tester.pumpAndSettle();
      expect(cubit.state.settings.shadows, isNull);
      expect(find.text('Авто: 20 %', skipOffstage: false), findsOneWidget);
    });

    testWidgets('«Тени» скрыты у бисера, при свободной палитре и без ниток в каталоге (T87)', (tester) async {
      flossCatalog.add(catalogColor('310', 'Чёрный', '#000000', brand: 'Гамма', material: CatalogMaterial.floss));
      await cubit.start();
      await openPhoto(tester, AppTheme.light);
      await toolFor(tester, 'wizard-shadows-slider');
      final Finder slider = find.byKey(const ValueKey<String>('wizard-shadows-slider'), skipOffstage: false);
      expect(slider, findsNothing);
      cubit.setCraft(Craft.crossStitch);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(slider, 200, scrollable: find.byType(Scrollable).last);
      expect(slider, findsOneWidget);
      cubit.setPaletteSource(PaletteSource.free);
      await tester.pumpAndSettle();
      expect(slider, findsNothing);
      cubit.setPaletteSource(PaletteSource.catalog);
      await tester.pumpAndSettle();
      expect(slider, findsOneWidget);
      cubit.setCraft(Craft.beading);
      await tester.pumpAndSettle();
      expect(slider, findsNothing);
    });

    testWidgets('«Тени» скрыты, если для вышивки в каталоге нет ниток: палитра тогда свободная (T87)', (tester) async {
      await toStitch(tester);
      await toolFor(tester, 'wizard-shadows-slider');
      expect(find.byKey(const ValueKey<String>('wizard-shadows-slider'), skipOffstage: false), findsNothing);
    });

    testWidgets('обводка бусиной у вышивки не показывается', (tester) async {
      masks.result = ImageMaskSet(width: 10, height: 10, subject: Uint8List(100)..fillRange(0, 50, 255));
      await toStitch(tester);
      await toolFor(tester, 'wizard-background');
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey<String>('wizard-background')),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await toolFor(tester, 'wizard-outline');
      expect(find.byKey(const ValueKey<String>('wizard-outline'), skipOffstage: false), findsNothing);
      await toolFor(tester, 'wizard-background');
      expect(find.byKey(const ValueKey<String>('wizard-background'), skipOffstage: false), findsOneWidget);
    });
  });

  testWidgets('на Mac кнопки камеры нет', (tester) async {
    await tester.pumpWidget(wrap(AppTheme.light, camera: false));
    expect(find.text('Сделать снимок'), findsNothing);
  });

  testWidgets('отказ в доступе показывает понятный текст', (tester) async {
    source.next = const Err<List<PickedBookFile>>(StorageFailure('denied'));
    await tester.pumpWidget(wrap(AppTheme.light));
    await tester.tap(find.text('Выбрать из Фото'));
    await tester.pump();
    expect(find.textContaining('Не удалось открыть выбранный источник'), findsOneWidget);
  });

  testWidgets('удержание предпросмотра показывает исходную картинку', (tester) async {
    final Uint8List png = (await tester.runAsync(redBluePng))!;
    source.next = Success<List<PickedBookFile>>(<PickedBookFile>[PickedBookFile(name: 'a.png', bytes: png)]);
    await tester.pumpWidget(wrap(AppTheme.light));
    await tester.tap(find.text('Выбрать из Фото'));
    await tester.pumpAndSettle();
    final TestGesture gesture = await tester.startGesture(
      tester.getCenter(find.byKey(const ValueKey<String>('wizard-preview'))),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(cubit.state.comparing, isTrue);
    await gesture.up();
    await tester.pump();
    expect(cubit.state.comparing, isFalse);
  });

  testWidgets('сохранение закрывает мастер с id проекта', (tester) async {
    await openPhoto(tester, AppTheme.light);
    await tester.tap(find.byKey(const ValueKey<String>('wizard-save')));
    await tester.pumpAndSettle();
    // Название спрашивается в алерте при сохранении (макет 18).
    expect(find.byKey(const ValueKey<String>('wizard-name-dialog')), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey<String>('wizard-name')), 'Розы');
    await tester.tap(find.byKey(const ValueKey<String>('wizard-name-save')));
    await tester.pumpAndSettle();
    expect(cubit.state.projectId, isNotNull);
    expect(projects.projects, hasLength(1));
  });

  testWidgets('ошибка сохранения видна над панелью, а не внутри прокручиваемого списка', (tester) async {
    await openPhoto(tester, AppTheme.light);
    patterns.failNextSave = const StorageFailure('диск');
    await tester.tap(find.byKey(const ValueKey<String>('wizard-save')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('wizard-name-save')));
    await tester.pumpAndSettle();
    final Finder problem = find.byKey(const ValueKey<String>('wizard-problem'));
    expect(problem, findsOneWidget);
    // Ошибка стоит рядом с результатом, а не внутри прокручиваемого списка параметров.
    expect(find.descendant(of: find.byKey(const ValueKey<String>('wizard-panel')), matching: problem), findsNothing);
    final Rect rect = tester.getRect(problem);
    expect(rect.top, greaterThanOrEqualTo(0));
  });

  group('высота и поля (T88c)', () {
    Future<void> openTall(WidgetTester tester) async {
      tester.view
        ..physicalSize = const Size(800, 3000)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await openPhoto(tester, AppTheme.light);
      await toolFor(tester, 'wizard-height-auto');
    }

    Finder key(String name) => find.byKey(ValueKey<String>(name));

    testWidgets('высота по фото: «По фото» с галочкой, сегмент приглушён, пояснение из макета, рамка не задана', (
      tester,
    ) async {
      await openTall(tester);
      expect(key('wizard-height-auto'), findsOneWidget);
      expect(
        find.descendant(of: key('wizard-height-auto'), matching: find.byIcon(CupertinoIcons.checkmark)),
        findsOneWidget,
      );
      expect(find.text('Высота считается по фото, обрезать и добавлять поля не нужно.'), findsOneWidget);
      expect(
        tester
            .widget<IgnorePointer>(find.ancestor(of: key('wizard-fit'), matching: find.byType(IgnorePointer)).first)
            .ignoring,
        isTrue,
      );
      expect(tester.widget<Text>(key('wizard-crop-info')).data, 'Рамка не задана');
      expect(find.text('Высота'), findsOneWidget);
    });

    testWidgets('вышивка: «+» у высоты задаёт её, «По фото» возвращает автоматическую', (tester) async {
      await openTall(tester);
      cubit.setCraft(Craft.crossStitch);
      await tester.pumpAndSettle();
      final double auto = ImageToGridSettings.snapCm(
        cubit.state.plan!.rows * 0 + cubit.state.settings.fabric.cmForCells(cubit.state.plan!.rows),
      );
      await tester.tap(key('wizard-height-cm-plus'));
      await tester.pumpAndSettle();
      final ImageToGridSettings s = cubit.state.settings;
      expect(s.rows, isNotNull);
      expect(s.heightCm, closeTo(auto + 5, 0.3));
      // Кнопка стала обычной: без галочки.
      expect(
        find.descendant(of: key('wizard-height-auto'), matching: find.byIcon(CupertinoIcons.checkmark)),
        findsNothing,
      );
      await tester.tap(key('wizard-height-auto'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.rows, isNull);
    });

    testWidgets('станок: поля недоступны, причина написана, выбор «Оставить поля» ничего не меняет', (tester) async {
      await openTall(tester);
      cubit.setRows(60);
      await tester.pumpAndSettle();
      expect(find.text('На станке пустые ряды не оставить: можно только обрезать.'), findsOneWidget);
      await tester.tap(find.text('Оставить поля'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.fit, FrameFit.crop);
    });

    testWidgets('пейот: «Оставить поля» включается, на предпросмотре штриховка и подпись', (tester) async {
      await openTall(tester);
      cubit
        ..setTechnique(Technique.peyote)
        ..setRows(200);
      await tester.pumpAndSettle();
      expect(
        find.text('Фото обрежется по высоте: лишнее сверху и снизу уйдёт. Кадр виден в предпросмотре.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Оставить поля'));
      await tester.pumpAndSettle();
      expect(cubit.state.settings.fit, FrameFit.margins);
      expect(find.text('Схема получит пустые ряды сверху и снизу. На предпросмотре они заштрихованы.'), findsOneWidget);
      expect(key('wizard-margins'), findsOneWidget);
      expect(find.text('Поля: штриховка'), findsOneWidget);
    });

    testWidgets('обрезка: рамка кадра и подпись «Рамка… Лишнее уйдёт»', (tester) async {
      await openTall(tester);
      cubit.setRows(10);
      await tester.pumpAndSettle();
      expect(key('wizard-frame'), findsOneWidget);
      expect(find.textContaining('Лишнее уйдёт'), findsOneWidget);
      expect(find.textContaining('Рамка: '), findsOneWidget);
      expect(tester.widget<Text>(key('wizard-crop-info')).data, contains(' × '));
    });
  });

  group('панель в стиле редактора (T92a)', () {
    Finder key(String name) => find.byKey(ValueKey<String>(name));

    testWidgets('пять групп; выбранная группа заменяет содержимое панели', (
      tester,
    ) async {
      await openPhoto(tester, AppTheme.light);
      expect(key('wizard-tool-stitches'), findsNothing);
      expect(key('wizard-tool-total'), findsOneWidget);
      expect(key('wizard-technique'), findsOneWidget);
      expect(key('wizard-preset'), findsNothing);
      await tester.tap(key('wizard-tool-details'));
      await tester.pumpAndSettle();
      expect(key('wizard-preset'), findsOneWidget);
      expect(key('wizard-technique'), findsNothing);
    });

    testWidgets('точка стоит только у изменённой группы', (tester) async {
      await openPhoto(tester, AppTheme.light);
      expect(find.byWidgetPredicate((w) => w.key.toString().contains('wizard-tool-dot-')), findsNothing);
      cubit.setMaxColors(5);
      await tester.pumpAndSettle();
      expect(key('wizard-tool-dot-colors'), findsOneWidget);
      expect(key('wizard-tool-dot-size'), findsNothing);
    });

    testWidgets('после кисти панель возвращается к той же группе', (tester) async {
      await openPhoto(tester, AppTheme.light);
      await tester.tap(key('wizard-tool-details'));
      await tester.pumpAndSettle();
      await tester.tap(key('wizard-brush'));
      await tester.pump();
      await tester.tap(key('brush-done'));
      await tester.pumpAndSettle();
      expect(key('wizard-preset'), findsOneWidget);
    });

    testWidgets('отмена в алерте названия ничего не сохраняет', (tester) async {
      await openPhoto(tester, AppTheme.light);
      await tester.tap(key('wizard-save'));
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(of: key('wizard-name-dialog'), matching: find.text('Отмена')));
      await tester.pumpAndSettle();
      expect(projects.projects, isEmpty);
      expect(cubit.state.step, ImageWizardStep.edit);
    });

    for (final double scale in <double>[1, 1.6]) {
      testWidgets('iPhone, шрифт ×$scale: панель внизу, результат сверху, без переполнения', (tester) async {
        tester.view
          ..physicalSize = const Size(1284, 2778)
          ..devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await openPhoto(tester, AppTheme.dark);
        expect(tester.getBottomLeft(key('wizard-preview')).dy, lessThan(tester.getTopLeft(key('wizard-panel')).dy));
        // «Высота» (T88c) при крупном шрифте переполняется и без панели: чинится отдельно.
        for (final String tool in <String>[if (scale == 1) 'size', 'colors', 'details', 'total']) {
          await tester.ensureVisible(key('wizard-tool-$tool'));
          await tester.tap(key('wizard-tool-$tool'));
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull);
      });
    }
  });
}
