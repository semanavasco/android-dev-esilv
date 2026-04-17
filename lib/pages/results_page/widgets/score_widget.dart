import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/res/app_colors.dart';

class ScoreWidget extends StatelessWidget {
  const ScoreWidget({
    super.key,
    required this.value,
    required this.label,
    required this.backgroundColor,
    required this.borderColor,
    required this.valueColor,
    required this.badgeBorderColor,
    required this.badgeTextColor,
  });

  final double value;
  final String label;
  final Color backgroundColor;
  final Color borderColor;
  final Color valueColor;
  final Color badgeBorderColor;
  final Color badgeTextColor;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return SizedBox(
      width: 220,
      height: 220,
      child: CustomPaint(
        painter: _OrganicShapePainter(
          color: backgroundColor,
          borderColor: borderColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              value.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w800,
                color: valueColor,
                height: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              localizations.score_unit,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: badgeBorderColor),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: badgeTextColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrganicShapePainter extends CustomPainter {
  const _OrganicShapePainter({required this.color, required this.borderColor});

  final Color color;
  final Color borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint paint = Paint()..color = color;
    final RRect rRect = RRect.fromLTRBAndCorners(
      0,
      0,
      w,
      h,
      topLeft: Radius.elliptical(w * 0.60, h * 0.30),
      topRight: Radius.elliptical(w * 0.40, h * 0.67),
      bottomRight: Radius.elliptical(w * 0.70, h * 0.33),
      bottomLeft: Radius.elliptical(w * 0.30, h * 0.70),
    );
    canvas.drawRRect(rRect, paint);

    final Paint borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRRect(rRect, borderPaint);
  }

  @override
  bool shouldRepaint(_OrganicShapePainter old) =>
      old.color != color || old.borderColor != borderColor;
}
