import 'package:flutter/material.dart';
class AppState extends ChangeNotifier {
  int counter = 0;
  void inc() { counter++; notifyListeners(); }
}
