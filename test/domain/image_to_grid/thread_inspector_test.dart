import 'package:beading/domain/catalog/catalog_color.dart';
import 'package:beading/domain/catalog/catalog_material.dart';
import 'package:beading/domain/grid/cell_position.dart';
import 'package:beading/domain/image_to_grid/generated_pattern.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_pipeline.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_request.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_settings.dart';
import 'package:beading/domain/image_to_grid/thread_check.dart';
import 'package:beading/domain/image_to_grid/thread_inspector.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:beading/domain/projects/craft.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_catalog_repository.dart';
import 'image_fixtures.dart';

void main() {
  final List<CatalogColor> catalog = <CatalogColor>[
    catalogColor('666', 'Red', '#E31D42', brand: 'DMC', material: CatalogMaterial.floss, series: 'Floss'),
    catalogColor('796', 'Blue', '#1020A0', brand: 'DMC', material: CatalogMaterial.floss, series: 'Floss'),
    catalogColor('B5', 'Green', '#10A030', brand: 'DMC', material: CatalogMaterial.floss, series: 'Floss'),
  ];

  // Слева красный, справа синий; у красного блока цвет на волос не совпадает с ниткой.
  const ImageToGridSettings settings = ImageToGridSettings(
    technique: Technique.crossStitch,
    columns: 8,
    maxColors: 2,
  );
  final ImageToGridRequest request = settings.toRequest(
    image: blockImage(
      <List<int>>[
        <int>[0xE0_20_40, 0x10_20_A0],
        <int>[0xE0_20_40, 0x10_20_A0],
      ],
      block: 16,
    ),
    catalog: catalog,
    brand: 'DMC',
  );
  final GeneratedPattern pattern = const ImageToGridPipeline().run(request);

  test('клетка: цвет фото, выбранная нитка и ближайшая из каталога', () {
    final ThreadCheck? check = ThreadInspector.inspect(
      request: request,
      pattern: pattern,
      position: const CellPosition(0, 0),
    );

    expect(check, isNotNull);
    expect(check!.source, const Rgb(0xE0, 0x20, 0x40));
    expect(check.top.first.entry.catalog!.code, '666');
    expect(check.verdict, ThreadVerdict.nearest);
  });

  test('клетка справа берёт синюю нитку', () {
    final ThreadCheck check = ThreadInspector.inspect(
      request: request,
      pattern: pattern,
      position: CellPosition(request.columns - 1, 0),
    )!;

    expect(check.chosen.catalog!.code, '796');
  });

  test('вне сетки или пустая клетка: проверять нечего', () {
    expect(ThreadInspector.inspect(request: request, pattern: pattern, position: const CellPosition(-1, 0)), isNull);
    expect(
      ThreadInspector.inspect(request: request, pattern: pattern, position: CellPosition(0, request.rows + 3)),
      isNull,
    );
  });
}
