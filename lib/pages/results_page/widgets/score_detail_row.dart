import 'package:flutter/material.dart';
import 'package:green_track/res/app_colors.dart';

class ScoreDetailRow extends StatelessWidget {
  const ScoreDetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.valueTonnes,
    required this.maxTonnes,
    required this.formattedValue,
  });

  final IconData icon;
  final String label;
  final double valueTonnes;
  final double maxTonnes;
  final String formattedValue;

  static const Color _barFilled = Color(0xFF38592D);
  static const Color _barBackground = AppColors.cardBackground;

  @override
  Widget build(BuildContext context) {
    final double ratio = maxTonnes > 0
        ? (valueTonnes / maxTonnes).clamp(0.0, 1.0)
        : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ),
            Text(
              formattedValue,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: _barFilled,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Stack(
              children: <Widget>[
                Container(
                  height: 14,
                  width: constraints.maxWidth,
                  decoration: BoxDecoration(
                    color: _barBackground,
                    borderRadius: BorderRadius.circular(500),
                  ),
                ),
                Container(
                  height: 14,
                  width: constraints.maxWidth * ratio,
                  decoration: BoxDecoration(
                    color: _barFilled,
                    borderRadius: BorderRadius.circular(500),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
