import 'package:flutter/material.dart';

class PickupProvider extends ChangeNotifier {
  int selectedDateIndex = -1;
  int selectedTimeIndex = -1;

  String? selectedDate;
  String? selectedTime;

  void selectDate(int index, String date) {
    selectedDateIndex = index;
    selectedDate = date;
    notifyListeners();
  }

  void selectTime(int index, String time) {
    selectedTimeIndex = index;
    selectedTime = time;
    notifyListeners();
  }

  bool get isComplete =>
      selectedDateIndex != -1 && selectedTimeIndex != -1;

  void clearPickup() {
    selectedDateIndex = -1;
    selectedTimeIndex = -1;
    selectedDate = null;
    selectedTime = null;
    notifyListeners();
  }
}