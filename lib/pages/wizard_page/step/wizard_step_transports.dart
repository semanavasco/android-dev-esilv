import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/models/wizard_data.dart';
import 'package:green_track/pages/shared/wizard.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:provider/provider.dart';

class WizardStepTransports extends StatelessWidget {
  const WizardStepTransports({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    final WizardData data = context.watch<WizardData>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            children: <Widget>[
              WizardStepTitle(title: localizations.section_transports),
              const SizedBox(height: 20),
              WizardSectionTitle(
                icon: AppIcons.car,
                title: localizations.transports_car,
              ),
              const SizedBox(height: 12),
              WizardSectionCard(
                title: localizations.transports_car,
                children: <Widget>[
                  WizardKeyValue(
                    label: localizations.transports_car_km_label,
                    value: localizations.transports_car_km_value(data.carKm),
                  ),
                  const SizedBox(height: 8),
                  _Slider(
                    value: data.carKm.toDouble(),
                    min: 0,
                    max: 15000,
                    divisions: 15,
                    onChanged: (double v) =>
                        context.read<WizardData>().updateCarKm(v.round()),
                  ),
                  const SizedBox(height: 16),
                  WizardKeyValue(
                    label: localizations.transports_car_passengers,
                    value: '${data.carPassengers}',
                  ),
                  const SizedBox(height: 8),
                  _PassengerSelector(
                    value: data.carPassengers,
                    onChanged: (int v) =>
                        context.read<WizardData>().updateCarPassengers(v),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              WizardSectionTitle(
                icon: AppIcons.bike,
                title: localizations.transports_bike,
              ),
              const SizedBox(height: 12),
              WizardSectionCard(
                title: localizations.transports_bike,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: WizardToggleButton(
                          label: localizations.transports_bike_type_mechanical,
                          selected: data.bikeType == BikeType.mechanical,
                          onTap: () => context
                              .read<WizardData>()
                              .updateBikeType(BikeType.mechanical),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: WizardToggleButton(
                          label: localizations.transports_bike_type_electric,
                          selected: data.bikeType == BikeType.electric,
                          onTap: () => context
                              .read<WizardData>()
                              .updateBikeType(BikeType.electric),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  WizardKeyValue(
                    label: localizations.transports_car_km_label,
                    value: localizations.transports_bike_km_value(data.bikeKm),
                  ),
                  const SizedBox(height: 8),
                  _Slider(
                    value: data.bikeKm.toDouble(),
                    min: 0,
                    max: 10000,
                    divisions: 10,
                    onChanged: (double v) =>
                        context.read<WizardData>().updateBikeKm(v.round()),
                  ),
                ],
              ),
            ],
          ),
        ),
        WizardBottomBar(
          onNext: onNext,
          nextLabel: localizations.buttons_bar_continue,
          onPrevious: null,
          previousLabel: localizations.buttons_bar_cancel,
        ),
      ],
    );
  }
}

class _Slider extends StatelessWidget {
  const _Slider({
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppColors.secondary,
        inactiveTrackColor: AppColors.white,
        thumbColor: AppColors.primaryDark,
        thumbShape: const _BarThumbShape(),
        trackHeight: 16,
        overlayColor: Colors.transparent,
        activeTickMarkColor: AppColors.primaryDark,
        inactiveTickMarkColor: AppColors.secondaryDark,
      ),
      child: Slider(
        value: value,
        min: min,
        max: max,
        divisions: divisions,
        onChanged: onChanged,
      ),
    );
  }
}

class _BarThumbShape extends SliderComponentShape {
  const _BarThumbShape();

  static const double _width = 4;
  static const double _height = 44;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      const Size(_width, _height);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Paint paint = Paint()
      ..color = AppColors.primaryDark
      ..style = PaintingStyle.fill;

    final RRect rRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: _width, height: _height),
      const Radius.circular(2),
    );
    context.canvas.drawRRect(rRect, paint);
  }
}

class _PassengerSelector extends StatelessWidget {
  const _PassengerSelector({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  static const List<String> _labels = <String>['1', '2', '3', '4', '5+'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List<Widget>.generate(_labels.length, (int i) {
        final int val = i + 1;
        final bool selected = value == val || (i == 4 && value >= 5);

        return GestureDetector(
          onTap: () => onChanged(val),
          child: Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: selected ? AppColors.secondary : AppColors.white,
              border: selected
                  ? Border.all(color: AppColors.primaryDark, width: 2)
                  : null,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(
              _labels[i],
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.primaryDark : Colors.black,
              ),
            ),
          ),
        );
      }),
    );
  }
}
