import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int count = 1;
  void increment() {
    count++;
    notifyListeners();
  }

  void decrement() {
    if (count > 1) {
      count--;
      notifyListeners();
    }
  }

  void reset() {
    count = 1;
    notifyListeners();
  }
}
