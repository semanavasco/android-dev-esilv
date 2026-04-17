import 'package:green_track/models/wizard_data.dart';

class CarbonScore {
  const CarbonScore({
    required this.transportKg,
    required this.housingKg,
    required this.consumptionMultiplier,
    required this.bikeBonus,
  });

  final double transportKg;
  final double housingKg;
  final double consumptionMultiplier;
  final double bikeBonus;

  double get rawKg => (transportKg + housingKg) * consumptionMultiplier;
  double get totalKg => rawKg * (1 - bikeBonus);
  double get totalTonnes => totalKg / 1000;

  double get transportTonnes => transportKg / 1000;
  double get housingTonnes => housingKg / 1000;
  double get consumptionTonnes => (rawKg - (transportKg + housingKg)) / 1000;
}

class CarbonCalculator {
  static double computeCarKg({required int km, required int passengers}) {
    final int n = passengers.clamp(1, 100);
    return (km * 0.14 + (1 + (n - 1) * 0.05)) / n;
  }

  static double computeBikeKg({required BikeType type, required int km}) {
    if (type == BikeType.electric) return km * 0.0015;
    return 0.0;
  }

  static double computeHousingKg({
    required int surface,
    required HousingType type,
    required HeatingSource source,
  }) {
    final double coeffBati = type == HousingType.apartment ? 0.8 : 1.2;
    final double coeffChauffage = switch (source) {
      HeatingSource.wood => 2.0,
      HeatingSource.electricity => 5.0,
      HeatingSource.gas => 20.0,
    };
    return surface * coeffBati * coeffChauffage;
  }

  static CarbonScore computeTotal(WizardData data) {
    final double carKg = computeCarKg(
      km: data.carKm,
      passengers: data.carPassengers,
    );
    final double bikeKg = data.bikeType != null
        ? computeBikeKg(type: data.bikeType!, km: data.bikeKm)
        : 0.0;
    final double transportKg = carKg + bikeKg;

    final double housingKg =
        (data.housingType != null &&
            data.housingSurface != null &&
            data.heatingSource != null)
        ? computeHousingKg(
            surface: data.housingSurface!,
            type: data.housingType!,
            source: data.heatingSource!,
          )
        : 0.0;

    final double consumptionMultiplier =
        data.consumptionType == ConsumptionType.newItems ? 1.3 : 1.0;

    final double bikeBonus = data.bikeType != null
        ? (data.bikeKm ~/ 1000) * 0.02
        : 0.0;

    return CarbonScore(
      transportKg: transportKg,
      housingKg: housingKg,
      consumptionMultiplier: consumptionMultiplier,
      bikeBonus: bikeBonus.clamp(0.0, 1.0),
    );
  }
}
