import 'package:beading/domain/image_to_grid/generator_profile.dart';
import 'package:beading/presentation/image_to_grid/image_wizard_cubit.dart';
import 'package:beading/presentation/image_to_grid/image_wizard_state.dart';
import 'package:beading/presentation/l10n/app_localizations.dart';
import 'package:beading/presentation/widgets/app_list_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Название набора калибровок для показа.
String generatorProfileName(AppLocalizations l10n, GeneratorProfile profile) => switch (profile.id) {
  GeneratorProfile.currentId => l10n.generatorProfileCurrent,
  GeneratorProfile.november13Id => l10n.generatorProfileNovember13,
  _ => l10n.generatorProfileCustom,
};

/// Открывает экран калибровки генератора. Набор живёт в настройках [ImageWizardCubit]: каждое число сразу пересчитывает
/// предпросмотр, возврат ничего не сбрасывает.
Future<void> showGeneratorProfileScreen(BuildContext context) {
  final ImageWizardCubit cubit = context.read<ImageWizardCubit>();
  return Navigator.of(context).push<void>(
    CupertinoPageRoute<void>(
      builder: (_) => BlocProvider<ImageWizardCubit>.value(value: cubit, child: const GeneratorProfileScreen()),
    ),
  );
}

/// Экран «Калибровка генератора»: выбор готового набора и все числа набора с кнопками «меньше / больше».
class GeneratorProfileScreen extends StatelessWidget {
  const GeneratorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ImageWizardCubit cubit = context.read<ImageWizardCubit>();
    return BlocBuilder<ImageWizardCubit, ImageWizardState>(
      buildWhen: (a, b) => a.settings.profile != b.settings.profile || a.calculating != b.calculating,
      builder: (context, state) {
        final GeneratorProfile p = state.settings.profile;
        void set(GeneratorProfile next) => cubit.setProfile(next);
        Widget number({
          required String id,
          required String title,
          required double value,
          required double step,
          required double min,
          required double max,
          required GeneratorProfile Function(double) apply,
          String? special,
          double specialAt = double.nan,
        }) => _NumberRow(
          id: id,
          title: title,
          value: value,
          step: step,
          min: min,
          max: max,
          special: value == specialAt ? special : null,
          onChanged: (v) => set(apply(v)),
        );
        return CupertinoPageScaffold(
          key: const ValueKey<String>('generator-profile'),
          navigationBar: CupertinoNavigationBar(
            middle: Text(l10n.generatorProfileTitle),
            leading: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(l10n.generatorProfileBack),
            ),
            trailing: state.calculating ? const CupertinoActivityIndicator() : null,
          ),
          child: SafeArea(
            child: ListView(
              children: <Widget>[
                AppListSection(
                  header: Text(l10n.generatorProfileSetHeader),
                  footer: Text(l10n.generatorProfileSetFooter),
                  children: <Widget>[
                    for (final GeneratorProfile preset in GeneratorProfile.presets)
                      CupertinoListTile(
                        key: ValueKey<String>('profile-${preset.id}'),
                        title: Text(generatorProfileName(l10n, preset)),
                        trailing: p == preset ? const Icon(CupertinoIcons.check_mark) : null,
                        onTap: () => set(preset),
                      ),
                    if (p.id == GeneratorProfile.customId)
                      CupertinoListTile(
                        title: Text(l10n.generatorProfileCustom),
                        trailing: const Icon(CupertinoIcons.check_mark),
                      ),
                  ],
                ),
                AppListSection(
                  header: Text(l10n.generatorProfileSnapHeader),
                  children: <Widget>[
                    number(
                      id: 'snapCandidates',
                      title: l10n.generatorProfileSnapCandidates,
                      value: p.snapCandidates.toDouble(),
                      step: 1,
                      min: 1,
                      max: 12,
                      apply: (v) => p.copyWith(snapCandidates: v.round()),
                    ),
                    number(
                      id: 'snapSlack',
                      title: l10n.generatorProfileSnapSlack,
                      value: p.snapSlackDeltaE,
                      step: 0.5,
                      min: 0,
                      max: 20,
                      apply: (v) => p.copyWith(snapSlackDeltaE: v),
                    ),
                    number(
                      id: 'foreignPenalty',
                      title: l10n.generatorProfileForeignPenalty,
                      value: p.foreignPenaltyDeltaE,
                      step: 0.5,
                      min: 0,
                      max: 10,
                      apply: (v) => p.copyWith(foreignPenaltyDeltaE: v),
                    ),
                  ],
                ),
                AppListSection(
                  header: Text(l10n.generatorProfileChromaHeader),
                  children: <Widget>[
                    number(
                      id: 'chromaSlack',
                      title: l10n.generatorProfileChromaSlack,
                      value: p.chromaSlack,
                      step: 0.5,
                      min: 0,
                      max: 10,
                      apply: (v) => p.copyWith(chromaSlack: v),
                    ),
                    number(
                      id: 'chromaPenalty',
                      title: l10n.generatorProfileChromaPenalty,
                      value: p.chromaPenalty,
                      step: 0.25,
                      min: 0,
                      max: 3,
                      apply: (v) => p.copyWith(chromaPenalty: v),
                    ),
                  ],
                ),
                AppListSection(
                  header: Text(l10n.generatorProfileBlendsHeader),
                  children: <Widget>[
                    CupertinoListTile(
                      title: Text(l10n.generatorProfileBlendLegacy),
                      trailing: CupertinoSwitch(
                        key: const ValueKey<String>('profile-blend-legacy'),
                        value: p.blendLegacyPairDeltaE != null,
                        onChanged: (on) => set(
                          on ? p.copyWith(blendLegacyPairDeltaE: 30) : p.copyWith(clearBlendLegacyPairDeltaE: true),
                        ),
                      ),
                    ),
                    if (p.blendLegacyPairDeltaE != null)
                      number(
                        id: 'blendLegacyPair',
                        title: l10n.generatorProfileBlendLegacyPair,
                        value: p.blendLegacyPairDeltaE!,
                        step: 1,
                        min: 5,
                        max: 60,
                        apply: (v) => p.copyWith(blendLegacyPairDeltaE: v),
                      )
                    else ...<Widget>[
                      number(
                        id: 'blendPairChroma',
                        title: l10n.generatorProfileBlendPairChroma,
                        value: p.blendMaxPairChroma,
                        step: 1,
                        min: 5,
                        max: 80,
                        apply: (v) => p.copyWith(blendMaxPairChroma: v),
                      ),
                      number(
                        id: 'blendPairLightness',
                        title: l10n.generatorProfileBlendPairLightness,
                        value: p.blendMaxPairLightness,
                        step: 1,
                        min: 5,
                        max: 100,
                        apply: (v) => p.copyWith(blendMaxPairLightness: v),
                      ),
                    ],
                    number(
                      id: 'blendMax',
                      title: l10n.generatorProfileBlendMax,
                      value: (p.blendMaxSuggestions ?? 0).toDouble(),
                      step: 1,
                      min: 0,
                      max: 40,
                      special: l10n.generatorProfileAuto,
                      specialAt: 0,
                      apply: (v) => v < 1
                          ? p.copyWith(clearBlendMaxSuggestions: true)
                          : p.copyWith(blendMaxSuggestions: v.round()),
                    ),
                    number(
                      id: 'blendMargin',
                      title: l10n.generatorProfileBlendMargin,
                      value: p.blendMargin,
                      step: 0.25,
                      min: 0,
                      max: 5,
                      apply: (v) => p.copyWith(blendMargin: v),
                    ),
                    number(
                      id: 'blendMinCells',
                      title: l10n.generatorProfileBlendMinCells,
                      value: p.blendMinCells.toDouble(),
                      step: 1,
                      min: 1,
                      max: 30,
                      apply: (v) => p.copyWith(blendMinCells: v.round()),
                    ),
                    number(
                      id: 'blendMinGain',
                      title: l10n.generatorProfileBlendMinGain,
                      value: p.blendMinGain,
                      step: 0.5,
                      min: 0,
                      max: 10,
                      apply: (v) => p.copyWith(blendMinGain: v),
                    ),
                  ],
                ),
                AppListSection(
                  header: Text(l10n.generatorProfileShadowsHeader),
                  children: <Widget>[
                    number(
                      id: 'shadowFadeL',
                      title: l10n.generatorProfileShadowFade,
                      value: p.shadowFadeL,
                      step: 1,
                      min: 10,
                      max: 60,
                      apply: (v) => p.copyWith(shadowFadeL: v),
                    ),
                    number(
                      id: 'shadowPenalty',
                      title: l10n.generatorProfileShadowPenalty,
                      value: p.shadowPenaltyPerGamma,
                      step: 0.5,
                      min: 0,
                      max: 20,
                      apply: (v) => p.copyWith(shadowPenaltyPerGamma: v),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NumberRow extends StatelessWidget {
  const _NumberRow({
    required this.id,
    required this.title,
    required this.value,
    required this.step,
    required this.min,
    required this.max,
    required this.onChanged,
    this.special,
  });

  final String id;
  final String title;
  final double value;
  final double step;
  final double min;
  final double max;
  final String? special;
  final ValueChanged<double> onChanged;

  String get _text => special ?? value.toStringAsFixed(step < 1 ? 2 : 0).replaceAll('.', ',');

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    void move(double delta) => onChanged((value + delta).clamp(min, max));
    return CupertinoListTile(
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CupertinoButton(
            key: ValueKey<String>('profile-$id-minus'),
            padding: EdgeInsets.zero,
            minimumSize: const Size(44, 44),
            onPressed: value <= min ? null : () => move(-step),
            child: Semantics(label: l10n.generatorProfileDecrease, child: const Icon(CupertinoIcons.minus_circle)),
          ),
          SizedBox(
            width: 52,
            child: Text(_text, key: ValueKey<String>('profile-$id-value'), textAlign: TextAlign.center),
          ),
          CupertinoButton(
            key: ValueKey<String>('profile-$id-plus'),
            padding: EdgeInsets.zero,
            minimumSize: const Size(44, 44),
            onPressed: value >= max ? null : () => move(step),
            child: Semantics(label: l10n.generatorProfileIncrease, child: const Icon(CupertinoIcons.plus_circle)),
          ),
        ],
      ),
    );
  }
}
