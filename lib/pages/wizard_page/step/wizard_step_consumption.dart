import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/models/wizard_data.dart';
import 'package:green_track/pages/shared/wizard.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:provider/provider.dart';

class WizardStepConsumption extends StatefulWidget {
  const WizardStepConsumption({
    super.key,
    required this.onNext,
    required this.onPrevious,
  });

  final VoidCallback onNext;
  final VoidCallback onPrevious;

  @override
  State<WizardStepConsumption> createState() => _WizardStepConsumptionState();
}

class _WizardStepConsumptionState extends State<WizardStepConsumption> {
  ConsumptionType? _equipmentChoice;

  void _update(ConsumptionType? equipment) {
    setState(() => _equipmentChoice = equipment);
    if (equipment != null) {
      context.read<WizardData>().updateConsumptionType(equipment);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            children: <Widget>[
              WizardStepTitle(title: localizations.section_consumption),
              const SizedBox(height: 20),
              WizardSectionTitle(
                icon: AppIcons.shoppingCart,
                title: localizations.consumption_equipment,
              ),
              const SizedBox(height: 12),
              WizardSectionCard(
                title: localizations.consumption_equipment,
                children: <Widget>[
                  WizardKeyValue(label: localizations.consumption_label),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: WizardToggleButton(
                          label: localizations.consumption_new,
                          selected:
                              _equipmentChoice == ConsumptionType.newItems,
                          onTap: () => _update(ConsumptionType.newItems),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: WizardToggleButton(
                          label: localizations.consumption_second_hand,
                          selected:
                              _equipmentChoice == ConsumptionType.secondHand,
                          onTap: () => _update(ConsumptionType.secondHand),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        WizardBottomBar(
          onNext: widget.onNext,
          onPrevious: widget.onPrevious,
          nextLabel: localizations.buttons_bar_compute,
          previousLabel: localizations.buttons_bar_previous,
        ),
      ],
    );
  }
}
