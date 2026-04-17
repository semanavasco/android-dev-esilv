import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/models/carbon_calculator.dart';
import 'package:green_track/models/wizard_data.dart';
import 'package:green_track/pages/results_page/widgets/compensation_card.dart';
import 'package:green_track/pages/results_page/widgets/score_detail_row.dart';
import 'package:green_track/pages/results_page/widgets/score_widget.dart';
import 'package:green_track/pages/shared/app_bar.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:provider/provider.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    final WizardData data = context.watch<WizardData>();
    final CarbonScore score = CarbonCalculator.computeTotal(data);

    final double totalKg = score.totalKg;
    final double totalTonnes = score.totalTonnes;
    final _ScoreTheme theme = _ScoreTheme.fromKg(totalKg);

    final double transportT = score.transportTonnes;
    final double housingT = score.housingTonnes;
    final double consumptionT = score.consumptionTonnes.abs();
    final double maxVal = <double>[
      transportT,
      housingT,
      consumptionT,
    ].reduce((double a, double b) => a > b ? a : b);

    final int trees = (totalKg / 25).ceil().clamp(0, 999);

    return Scaffold(
      appBar: GreenTrackAppBar(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: <Widget>[
          Text(
            localizations.section_results,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: ScoreWidget(
              value: totalTonnes,
              label: theme.label(localizations),
              backgroundColor: theme.background,
              borderColor: theme.border,
              valueColor: theme.value,
              badgeBorderColor: theme.border,
              badgeTextColor: theme.value,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: const Color(0xFFE2E2DF)),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  localizations.score_details_title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 16),
                ScoreDetailRow(
                  icon: AppIcons.car,
                  label: localizations.score_details_label_transports,
                  valueTonnes: transportT,
                  maxTonnes: maxVal,
                  formattedValue: localizations.score_details_value(
                    double.parse(transportT.toStringAsFixed(1)),
                  ),
                ),
                const SizedBox(height: 12),
                ScoreDetailRow(
                  icon: AppIcons.house,
                  label: localizations.score_details_label_housing,
                  valueTonnes: housingT,
                  maxTonnes: maxVal,
                  formattedValue: localizations.score_details_value(
                    double.parse(housingT.toStringAsFixed(1)),
                  ),
                ),
                const SizedBox(height: 12),
                ScoreDetailRow(
                  icon: AppIcons.shoppingCart,
                  label: localizations.score_details_label_consumption,
                  valueTonnes: consumptionT,
                  maxTonnes: maxVal,
                  formattedValue: localizations.score_details_value(
                    double.parse(consumptionT.toStringAsFixed(1)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          CompensationCard(trees: trees),
        ],
      ),
    );
  }
}

class _ScoreTheme {
  const _ScoreTheme({
    required this.background,
    required this.border,
    required this.value,
    required this.labelKey,
  });

  final Color background;
  final Color border;
  final Color value;
  final String labelKey;

  String label(AppLocalizations localizations) => switch (labelKey) {
    'excellent' => localizations.score_label_excellent,
    'good' => localizations.score_label_good,
    'fair' => localizations.score_label_fair,
    'poor' => localizations.score_label_poor,
    _ => localizations.score_label_very_poor,
  };

  static _ScoreTheme fromKg(double kg) {
    if (kg <= 500) {
      return const _ScoreTheme(
        background: AppColors.scoreExcellentBackground,
        border: AppColors.scoreExcellentBorder,
        value: AppColors.scoreExcellentValue,
        labelKey: 'excellent',
      );
    } else if (kg <= 1500) {
      return const _ScoreTheme(
        background: AppColors.scoreGoodBackground,
        border: AppColors.scoreGoodBorder,
        value: AppColors.scoreGoodValue,
        labelKey: 'good',
      );
    } else if (kg <= 3000) {
      return const _ScoreTheme(
        background: AppColors.scoreFairBackground,
        border: AppColors.scoreFairBorder,
        value: AppColors.scoreFairValue,
        labelKey: 'fair',
      );
    } else if (kg < 8000) {
      return const _ScoreTheme(
        background: AppColors.scorePoorBackground,
        border: AppColors.scorePoorBorder,
        value: AppColors.scorePoorValue,
        labelKey: 'poor',
      );
    } else {
      return const _ScoreTheme(
        background: AppColors.scoreVeryPoorBackground,
        border: AppColors.scoreVeryPoorBorder,
        value: AppColors.scoreVeryPoorValue,
        labelKey: 'very_poor',
      );
    }
  }
}
