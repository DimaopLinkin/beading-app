import 'package:beading/domain/image_to_grid/palette_entry.dart';
import 'package:beading/domain/image_to_grid/thread_check.dart';
import 'package:beading/domain/palette/rgb.dart';
import 'package:beading/presentation/l10n/app_localizations.dart';
import 'package:beading/presentation/theme/tokens.dart';
import 'package:beading/presentation/widgets/color_swatch.dart';
import 'package:flutter/cupertino.dart';

/// Лист «Проверка нитки» (T111): цвет клетки на фото, выбранная нитка, ближайшие нитки каталога с ΔE и вердикт.
/// [check] `null` — для клетки проверять нечего.
Future<void> showThreadCheckSheet(BuildContext context, ThreadCheck? check) => showCupertinoSheet<void>(
  context: context,
  builder: (_) => ThreadCheckSheet(check: check),
);

class ThreadCheckSheet extends StatelessWidget {
  const ThreadCheckSheet({required this.check, super.key});

  final ThreadCheck? check;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AppTokensData tokens = context.tokens;
    final ThreadCheck? result = check;
    final Color secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return CupertinoPageScaffold(
      key: const ValueKey<String>('thread-check-sheet'),
      navigationBar: CupertinoNavigationBar(
        automaticallyImplyLeading: false,
        middle: Text(l10n.threadCheckTitle),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.square(tokens.minTapTarget),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.ok),
        ),
      ),
      child: SafeArea(
        child: result == null
            ? Padding(
                padding: EdgeInsets.all(tokens.spacing.l),
                child: Text(l10n.threadCheckNone, style: TextStyle(color: secondary)),
              )
            : ListView(
                padding: EdgeInsets.all(tokens.spacing.m),
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      _Sample(label: l10n.threadCheckSource, rgb: result.source),
                      SizedBox(width: tokens.spacing.l),
                      _Sample(label: l10n.threadCheckChosen, rgb: result.chosen.rgb),
                    ],
                  ),
                  SizedBox(height: tokens.spacing.m),
                  Text(
                    key: const ValueKey<String>('thread-check-verdict'),
                    _verdictText(l10n, result.verdict),
                    style: const TextStyle(fontSize: 15),
                  ),
                  SizedBox(height: tokens.spacing.l),
                  Text(l10n.threadCheckNearestTitle, style: TextStyle(fontSize: 13, color: secondary)),
                  SizedBox(height: tokens.spacing.s),
                  for (final ThreadCandidate row in result.top) _Row(row: row),
                ],
              ),
      ),
    );
  }

  static String _verdictText(AppLocalizations l10n, ThreadVerdict verdict) => switch (verdict) {
    ThreadVerdict.nearest => l10n.threadCheckVerdictNearest,
    ThreadVerdict.brandPreferred => l10n.threadCheckVerdictBrand,
    ThreadVerdict.notInPalette => l10n.threadCheckVerdictMissing,
    ThreadVerdict.paletteHasNearer => l10n.threadCheckVerdictPalette,
  };
}

class _Sample extends StatelessWidget {
  const _Sample({required this.label, required this.rgb});

  final String label;
  final Rgb rgb;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      ColorSwatchView(rgb: rgb, size: 64, radius: 12),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(fontSize: 13, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
    ],
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.row});

  final ThreadCandidate row;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final PaletteEntry entry = row.entry;
    final String name = entry.catalog == null
        ? ''
        : '${entry.catalog!.brand} ${entry.catalog!.code} · ${entry.catalog!.name}';
    final String badge = row.chosen
        ? l10n.threadCheckBadgeChosen
        : row.inPalette
        ? l10n.threadCheckBadgeInPalette
        : l10n.threadCheckBadgeMissing;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          ColorSwatchView(rgb: entry.rgb, size: 36, radius: 8),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(
                  badge,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: row.chosen ? FontWeight.w600 : FontWeight.w400,
                    color: row.chosen || row.inPalette
                        ? CupertinoColors.activeBlue.resolveFrom(context)
                        : CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ],
            ),
          ),
          Text(
            l10n.threadCheckDelta(row.deltaE.toStringAsFixed(1)),
            style: TextStyle(fontSize: 15, color: CupertinoColors.secondaryLabel.resolveFrom(context)),
          ),
        ],
      ),
    );
  }
}
