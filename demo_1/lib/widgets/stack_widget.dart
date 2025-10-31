import 'package:flutter/material.dart';

class StackWidget extends StatelessWidget {
  const StackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.topRight,
      children: [
        Container(color: Colors.green, height: 150.0),
        Container(color: Colors.white, height: 100.0, width: 200.0),
        Container(color: Colors.red, height: 50.0, width: 100.0),
        Icon(Icons.abc, size: 56.0),
      ],
    );
  }
}
