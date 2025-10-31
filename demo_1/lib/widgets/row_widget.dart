import 'package:demo_1/widgets/card_widget.dart';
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
          CardWidget(icon: Icons.abc),
          CardWidget(icon: Icons.baby_changing_station),
          CardWidget(icon: Icons.cabin),
          CardWidget(icon: Icons.dangerous),
          CardWidget(icon: Icons.e_mobiledata),
          CardWidget(icon: Icons.face),
          CardWidget(icon: Icons.gps_fixed),
          CardWidget(icon: Icons.h_mobiledata),
          CardWidget(icon: Icons.ice_skating),
          CardWidget(icon: Icons.javascript),
          CardWidget(icon: Icons.kayaking),
          CardWidget(icon: Icons.label),
        ],
      ),
    );
  }
}
