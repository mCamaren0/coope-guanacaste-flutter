import 'package:demo_1/database/preferencias_usuario.dart';
import 'package:flutter/material.dart';

class InspeccionProvider extends ChangeNotifier {
  // Cuando extiende de ChangeNotifier se aplica un Provider a la clase

  bool _active = false;
  bool get active => _active;

  InspeccionProvider() {
    iniciarEstado();
    /* Manera alternativa de manejar el asincronismo
    PreferenciasUsuario.instance.obtenerEstadoInspeccion().then((value) {
      _active = value;
      notifyListeners();
    });*/
  }

  void iniciarEstado() async {
    final prefs = PreferenciasUsuario.instance;
    _active = await prefs.obtenerEstadoInspeccion();
    notifyListeners();
  }

  void cambiarInspeccion() {
    _active = !_active;
    notifyListeners(); // Notifica el cambio en el provider
  }

  void iniciarInspeccion() {
    _active = true;
    PreferenciasUsuario.instance.guardarEstadoInspeccion(_active).then((_) {
      notifyListeners(); // Notifica el cambio en el provider
    });
  }

  void finalizarInspeccion() {
    _active = false;
    PreferenciasUsuario.instance.guardarEstadoInspeccion(_active).then((_) {
      notifyListeners(); // Notifica el cambio en el provider
    });
  }
}
