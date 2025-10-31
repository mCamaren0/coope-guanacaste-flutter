import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final size = 48.0;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: SizedBox(height: 52.0, child: Icon(icon, size: size)),
      ),
    );
  }
}
