import 'package:beading/domain/printing/print_options.dart';
import 'package:equatable/equatable.dart';

/// Прямоугольник клеток схемы на одной странице: `[column, column + columns) × [row, row + rows)`.
final class PrintTile extends Equatable {
  const PrintTile({required this.column, required this.row, required this.columns, required this.rows});

  final int column;
  final int row;
  final int columns;
  final int rows;

  int get columnEnd => column + columns;
  int get rowEnd => row + rows;

  @override
  List<Object?> get props => <Object?>[column, row, columns, rows];
}

/// Раскладка листов схемы в масштабе «10 крестиков = 3 см»: клетка 3 мм при любом формате.
///
/// Считается в пикселях растра ([PrintPaper.pixelsPerMm]). Страницы нарезаны так, что число клеток кратно десяти:
/// границы совпадают с подписями, а номера на краях сходятся с соседней страницей. Легенда печатается отдельно на
/// листах A4 ([LegendLayout]).
final class PrintLayout {
  PrintLayout(this.paper)
    : pixelsPerMm = paper.pixelsPerMm,
      cellPx = 3 * paper.pixelsPerMm,
      pageWidthPx = paper.widthMm * paper.pixelsPerMm,
      pageHeightPx = paper.heightMm * paper.pixelsPerMm,
      marginPx = 10 * paper.pixelsPerMm,
      axisPx = 7 * paper.pixelsPerMm,
      footerPx = 9 * paper.pixelsPerMm;

  /// Шаг крупной линии и подписей, клеток.
  static const int majorStep = 10;

  final PrintPaper paper;
  final int pixelsPerMm;
  final int cellPx;
  final int pageWidthPx;
  final int pageHeightPx;
  final int marginPx;

  /// Полоса с номерами вдоль каждой стороны сетки.
  final int axisPx;

  /// Подпись внизу листа.
  final int footerPx;

  int get gridLeftPx => marginPx + axisPx;
  int get gridTopPx => marginPx + axisPx;

  int get tileColumns => ((pageWidthPx - 2 * gridLeftPx) ~/ cellPx) ~/ majorStep * majorStep;
  int get tileRows => ((pageHeightPx - 2 * gridTopPx - footerPx) ~/ cellPx) ~/ majorStep * majorStep;

  /// Страницы по строкам сверху вниз, слева направо.
  ///
  /// Число страниц минимальное, а клетки делятся между ними поровну (границы по десяткам), чтобы не было листа с
  /// узкой полоской в десять рядов.
  List<PrintTile> tiles({required int columns, required int rows}) {
    if (columns <= 0 || rows <= 0) return const <PrintTile>[];
    final List<int> cols = balancedSplit(columns, tileColumns);
    final List<int> rws = balancedSplit(rows, tileRows);
    final List<PrintTile> result = <PrintTile>[];
    int row = 0;
    for (final int r in rws) {
      int column = 0;
      for (final int c in cols) {
        result.add(PrintTile(column: column, row: row, columns: c, rows: r));
        column += c;
      }
      row += r;
    }
    return result;
  }

  /// Делит [total] клеток на минимальное число частей не больше [maxPerPart]; части почти равны, а границы кратны
  /// [majorStep] (короче может быть только последняя часть).
  static List<int> balancedSplit(int total, int maxPerPart) {
    if (total <= 0) return const <int>[];
    final int parts = (total + maxPerPart - 1) ~/ maxPerPart;
    final int units = (total + majorStep - 1) ~/ majorStep;
    final int base = units ~/ parts;
    final int extra = units % parts;
    final List<int> sizes = <int>[for (int i = 0; i < parts; i++) (base + (i < extra ? 1 : 0)) * majorStep];
    sizes[parts - 1] -= units * majorStep - total;
    return sizes;
  }

  /// Страниц всего: листы схемы и листы легенды на [colors] цветов.
  int pageCount({required int columns, required int rows, required int colors}) =>
      tiles(columns: columns, rows: rows).length + LegendLayout.pageCount(colors);

  /// Абсолютные границы, кратные [majorStep], внутри `[start, end]`: для них рисуем крупную линию и номер.
  static List<int> majorLines(int start, int end) => <int>[
    for (int value = ((start + majorStep - 1) ~/ majorStep) * majorStep; value <= end; value += majorStep) value,
  ];
}

/// Легенда: всегда лист A4 (растр 10 px/мм), цвета в одну или две колонки по номерам игольницы.
abstract final class LegendLayout {
  static const PrintPaper paper = PrintPaper.a4;
  static const int pageWidthPx = 2100;
  static const int pageHeightPx = 2970;
  static const int marginPx = 100;
  static const int titlePx = 140;
  static const int footerPx = 90;
  static const int rowPx = 56;
  static const int columnGapPx = 60;

  static const int rowsPerColumn = (pageHeightPx - 2 * marginPx - titlePx - footerPx) ~/ rowPx;
  static const int columnsPerPage = 2;
  static const int rowsPerPage = rowsPerColumn * columnsPerPage;

  /// Листов легенды на [colors] цветов; для схемы без цветов лист не нужен.
  static int pageCount(int colors) => colors <= 0 ? 0 : (colors + rowsPerPage - 1) ~/ rowsPerPage;
}
