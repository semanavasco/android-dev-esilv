import 'package:flutter/foundation.dart';

enum BikeType { mechanical, electric }

enum HousingType { apartment, house }

enum HeatingSource { wood, gas, electricity }

enum ConsumptionType { newItems, secondHand }

class WizardData extends ChangeNotifier {
  // Transports
  int carKm = 12000;
  int carPassengers = 1;
  BikeType? bikeType;
  int bikeKm = 1000;

  // Housing
  HousingType? housingType;
  int? housingSurface;
  HeatingSource? heatingSource;

  // Consumption
  ConsumptionType? consumptionType;

  void updateCarKm(int value) {
    carKm = value;
    notifyListeners();
  }

  void updateCarPassengers(int value) {
    carPassengers = value;
    notifyListeners();
  }

  void updateBikeType(BikeType value) {
    bikeType = value;
    notifyListeners();
  }

  void updateBikeKm(int value) {
    bikeKm = value;
    notifyListeners();
  }

  void updateHousingType(HousingType value) {
    housingType = value;
    notifyListeners();
  }

  void updateHousingSurface(int? value) {
    housingSurface = value;
    notifyListeners();
  }

  void updateHeatingSource(HeatingSource value) {
    heatingSource = value;
    notifyListeners();
  }

  void updateConsumptionType(ConsumptionType value) {
    consumptionType = value;
    notifyListeners();
  }
}
