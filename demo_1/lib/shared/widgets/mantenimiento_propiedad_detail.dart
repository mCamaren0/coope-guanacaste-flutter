import 'package:demo_1/shared/widgets/title_field.dart';
import 'package:flutter/material.dart';

class MantenimientoPropiedadDetail extends StatelessWidget {
  const MantenimientoPropiedadDetail({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
  });
  final Widget leading;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading,
      title: TitleField(title: title),
      subtitle: Text(subtitle),
    );
  }
}
