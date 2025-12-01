import 'package:flutter/material.dart';

class MantenimientoLogo extends StatelessWidget {
  const MantenimientoLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        const SizedBox(height: 40),
        Center(child: Image.asset('assets/images/mechanical.png', height: 120)),
        const SizedBox(height: 10),
        Text("Trifasic", style: textTheme.headlineMedium),
      ],
    );
  }
}
