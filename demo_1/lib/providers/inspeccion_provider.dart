import 'package:flutter/material.dart';

class InspeccionProvider extends ChangeNotifier {
  // Cuando extiende de ChangeNotifier se aplica un Provider a la clase

  bool _active = false;
  bool get active => _active;

  void cambiarInspeccion() {
    _active = !_active;
    notifyListeners(); // Notifica el cambio en el provider
  }

  void finaizarInspeccion() {
    _active = false;
    notifyListeners(); // Notifica el cambio en el provider
  }
}
