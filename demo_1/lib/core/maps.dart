import 'package:demo_1/features/02_navigation/ui/equipo_detail_by_argument.dart';
import 'package:demo_1/features/06_bloc_cubit_api/ui/mantenimiento_form.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/ui/mantenimiento_update_form.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/ui/login_page.dart';
import 'package:demo_1/home_page.dart';
import 'package:flutter/material.dart';

final Map<String, WidgetBuilder> routes = {
  "/home": (context) => HomePage(),
  "/login": (context) => LoginPage(),
  "/equipo": (context) => EquipoDetailByArgument(),
  "/mantenimiento": (context) => MantenimientoForm(),
  "/mantenimiento_get": (context) => MantenimientoUpdateForm(),
};

final Map<String, IconData> tipoEquipoToIcon = {
  'Transformador': Icons.electric_meter,
  'Poste': Icons.electric_bolt,
  'Interruptor': Icons.toggle_on,
  'Línea': Icons.linear_scale,
  'Compensador': Icons.battery_charging_full,
  'Seccionador': Icons.segment,
  'Aislador': Icons.block, //
  'Batería': Icons.battery_full, //
  'Transformador de medición': Icons.speed, //
  'Pararrayos': Icons.flash_on, //
  'Panel': Icons.dashboard,
  'Línea subterránea': Icons.arrow_downward,
  'Auto-Transformador': Icons.sync_alt, //
  'Regulador': Icons.tune, //
};

final Map<String, List<Color>> prioridadToColor = {
  "alta": [Colors.red, Colors.white],
  "media": [Colors.yellow, Colors.black],
  "baja": [Colors.green, Colors.white],
};

final Map<String, IconData> tipoMantenimientoToIcon = {
  'Preventivo': Icons.build,
  'Correctivo': Icons.report_problem,
};
