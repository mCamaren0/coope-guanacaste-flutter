import 'package:flutter/material.dart';

class EquipoPropiedadCard extends StatelessWidget {
  const EquipoPropiedadCard({
    super.key,
    required this.propiedad,
    required this.valor,
  });
  final String propiedad;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
      child: Card(
        child: Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Positioned(
              top: 10,
              left: 10,
              child: Text(propiedad.toUpperCase(), style: textTheme.bodyMedium),
            ),
            Text(
              valor,
              style: textTheme.titleLarge,
              maxLines: 2,
              overflow: TextOverflow.visible,
            ),
          ],
        ),
      ),
    );
  }
}
