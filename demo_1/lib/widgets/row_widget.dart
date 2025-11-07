import 'package:demo_1/widgets/equipo_icon.dart';
import 'package:flutter/material.dart';

class RowWidget extends StatelessWidget {
  const RowWidget({super.key, required this.rigthToLeft});
  final bool rigthToLeft;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        textDirection: rigthToLeft ? TextDirection.rtl : TextDirection.ltr,
        children: [
          /*EquipoIcon(icon: Icons.electric_meter), //Transformador
          EquipoIcon(icon: Icons.electric_bolt), //Poste
          EquipoIcon(icon: Icons.toggle_on), //Interruptor
          EquipoIcon(icon: Icons.linear_scale), //Línea
          EquipoIcon(icon: Icons.battery_charging_full), //Compensador
          EquipoIcon(icon: Icons.segment), //Seccionador
          EquipoIcon(icon: Icons.block), //Aislador
          EquipoIcon(icon: Icons.battery_full), //Batería
          EquipoIcon(icon: Icons.speed), //Transformador de medición
          EquipoIcon(icon: Icons.flash_on), //Pararrayos
          EquipoIcon(icon: Icons.dashboard), //Panel
          EquipoIcon(icon: Icons.arrow_downward), //Línea subterránea
          EquipoIcon(icon: Icons.sync_alt), //Auto-Transformador
          EquipoIcon(icon: Icons.tune), // Regulador*/
        ],
      ),
    );
  }
}
