import 'package:demo_1/features/03_provider_shared_preferences/config/preferencias_usuario.dart';
import 'package:flutter/material.dart';

class InspeccionProvider extends ChangeNotifier {
  // Cuando extiende de ChangeNotifier se aplica un Provider a la clase

  bool _active = false;
  bool get active => _active;

  InspeccionProvider() {
    _iniciarEstado();
    /* Manera alternativa de manejar el asincronismo
    PreferenciasUsuario.instance.obtenerEstadoInspeccion().then((value) {
      _active = value;
      notifyListeners();
    });*/
  }

  void _iniciarEstado() async {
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
