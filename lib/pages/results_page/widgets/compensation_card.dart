import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';

class CompensationCard extends StatelessWidget {
  const CompensationCard({super.key, required this.trees});

  final int trees;

  static const Color _background = Color(0xFFF0F8E8);

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    final int displayTrees = trees.clamp(0, 999);

    return Container(
      decoration: BoxDecoration(
        color: _background,
        border: Border.all(color: AppColors.cardContainer),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            localizations.score_compensation_title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 20,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.primaryDark,
                fontFamily: 'PlusJakartaSans',
                height: 1.4,
              ),
              children: <InlineSpan>[
                const TextSpan(text: 'Il faudrait planter '),
                TextSpan(
                  text: '$displayTrees arbres',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(
                  text: ' pour compenser votre empreinte actuelle.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _background,
              border: Border.all(color: AppColors.cardContainer),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: <Widget>[
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 10,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: displayTrees.clamp(0, 30),
                  itemBuilder: (_, __) => Center(
                    child: Icon(
                      AppIcons.forest,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                if (displayTrees > 30) ...<Widget>[
                  const SizedBox(height: 10),
                  Container(
                    width: 90,
                    height: 26,
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '+ ${displayTrees - 30}',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
