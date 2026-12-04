import 'package:beading/domain/grid/cell_position.dart';
import 'package:beading/domain/image_to_grid/cell_sampler.dart';
import 'package:beading/domain/image_to_grid/frame_planner.dart';
import 'package:beading/domain/image_to_grid/generated_pattern.dart';
import 'package:beading/domain/image_to_grid/image_to_grid_request.dart';
import 'package:beading/domain/image_to_grid/thread_check.dart';
import 'package:beading/domain/palette/rgb.dart';

/// Проверка нитки клетки готовой схемы (T112): средний цвет клетки на фото против всего каталога запроса.
///
/// Цвет берётся с исходного кадра запроса, без подготовки фото и подъёма теней: так видно, насколько итог ушёл от
/// фото. Одиночные клетки считает [CellSampler] целиком, поэтому метод зовут по касанию, а не на каждый кадр.
abstract final class ThreadInspector {
  /// [position] — в полной сетке [pattern] (с полями рамки). `null`: клетка вне внутренней сетки, пуста или без
  /// каталога.
  static ThreadCheck? inspect({
    required ImageToGridRequest request,
    required GeneratedPattern pattern,
    required CellPosition position,
  }) {
    final FramePlan? frame = request.frame;
    final int column = position.column - (frame?.offsetColumn ?? 0);
    final int row = position.row - (frame?.offsetRow ?? 0);
    if (position.column < 0 ||
        position.row < 0 ||
        position.column >= pattern.grid.width ||
        position.row >= pattern.grid.height ||
        column < 0 ||
        row < 0 ||
        column >= request.columns ||
        row >= request.rows) {
      return null;
    }
    final int value = pattern.grid.at(position.column, position.row);
    if (value == 0 || value > pattern.palette.length) return null;
    final SampledCells cells = const CellSampler().sample(
      image: request.image,
      geometry: request.geometry,
      metrics: request.metrics,
      columns: request.columns,
      rows: request.rows,
    );
    final Rgb? source = cells.colors[row * request.columns + column];
    if (source == null) return null;
    return ThreadChecker.check(
      source: source,
      constraint: request.constraint,
      palette: pattern.palette,
      chosen: pattern.palette[value - 1],
    );
  }
}
