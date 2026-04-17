import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/models/wizard_data.dart';
import 'package:green_track/pages/shared/wizard.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:provider/provider.dart';

class WizardStepHousing extends StatelessWidget {
  const WizardStepHousing({
    super.key,
    required this.onNext,
    required this.onPrevious,
  });

  final VoidCallback onNext;
  final VoidCallback onPrevious;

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
              WizardStepTitle(title: localizations.section_housing),
              const SizedBox(height: 20),
              WizardSectionTitle(
                icon: AppIcons.house,
                title: localizations.housing_characteristics,
              ),
              const SizedBox(height: 12),
              WizardSectionCard(
                title: localizations.housing_characteristics,
                children: <Widget>[
                  WizardKeyValue(
                    label: localizations.housing_characteristics_type_label,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: WizardToggleButton(
                          label: localizations
                              .housing_characteristics_type_apartment,
                          selected: data.housingType == HousingType.apartment,
                          onTap: () => context
                              .read<WizardData>()
                              .updateHousingType(HousingType.apartment),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: WizardToggleButton(
                          label:
                              localizations.housing_characteristics_type_house,
                          selected: data.housingType == HousingType.house,
                          onTap: () => context
                              .read<WizardData>()
                              .updateHousingType(HousingType.house),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  WizardKeyValue(
                    label: localizations.housing_characteristics_surface_label,
                  ),
                  const SizedBox(height: 8),
                  _SurfaceTextField(
                    hint: localizations.housing_characteristics_surface_hint,
                    suffix:
                        localizations.housing_characteristics_surface_suffix,
                    onChanged: (int? v) =>
                        context.read<WizardData>().updateHousingSurface(v),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              WizardSectionTitle(
                icon: AppIcons.heating,
                title: localizations.housing_heating_source,
              ),
              const SizedBox(height: 12),
              WizardSectionCard(
                title: localizations.housing_heating_source,
                children: <Widget>[
                  _HeatingOption(
                    label: localizations.housing_heating_source_wood,
                    selected: data.heatingSource == HeatingSource.wood,
                    onTap: () => context.read<WizardData>().updateHeatingSource(
                      HeatingSource.wood,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _HeatingOption(
                    label: localizations.housing_heating_source_gas,
                    selected: data.heatingSource == HeatingSource.gas,
                    onTap: () => context.read<WizardData>().updateHeatingSource(
                      HeatingSource.gas,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _HeatingOption(
                    label: localizations.housing_heating_source_electricity,
                    selected: data.heatingSource == HeatingSource.electricity,
                    onTap: () => context.read<WizardData>().updateHeatingSource(
                      HeatingSource.electricity,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        WizardBottomBar(
          onNext: onNext,
          onPrevious: onPrevious,
          nextLabel: localizations.buttons_bar_continue,
          previousLabel: localizations.buttons_bar_previous,
        ),
      ],
    );
  }
}

class _SurfaceTextField extends StatelessWidget {
  const _SurfaceTextField({
    required this.hint,
    required this.suffix,
    required this.onChanged,
  });

  final String hint;
  final String suffix;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: <Widget>[
          Icon(AppIcons.squareFoot, size: 16, color: AppColors.secondaryDark),
          const SizedBox(width: 6),
          Expanded(
            child: TextField(
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.primaryDark,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                  color: AppColors.disabled,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              onChanged: (String v) {
                final int? parsed = int.tryParse(v);
                onChanged(parsed != null && parsed > 0 ? parsed : null);
              },
            ),
          ),
          Text(
            suffix,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeatingOption extends StatelessWidget {
  const _HeatingOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 41,
        decoration: BoxDecoration(
          color: selected ? AppColors.secondary : AppColors.white,
          border: selected
              ? Border.all(color: AppColors.primaryDark, width: 2)
              : null,
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? AppColors.primaryDark
                      : AppColors.secondaryDark,
                ),
              ),
            ),
            if (selected)
              Container(
                width: 25,
                height: 25,
                decoration: const BoxDecoration(
                  color: AppColors.primaryDark,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 14,
                  color: AppColors.white,
                ),
              )
            else
              Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.cardContainer, width: 2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
