import 'package:flutter/material.dart';

class RowWidget extends StatelessWidget {
  const RowWidget({super.key, required this.rigthToLeft});
  final bool rigthToLeft;

  @override
  Widget build(BuildContext context) {
    final size = 48.0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      textDirection: rigthToLeft ? TextDirection.rtl : TextDirection.ltr,
      children: [
        Icon(Icons.gps_fixed, size: size),
        Icon(Icons.blender, size: size),
        Icon(Icons.label, size: size),
      ],
    );
  }
}
