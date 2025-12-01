import 'package:demo_1/features/02_navigation/events/navigation_by_param.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/widgets/equipo_detail_content.dart';
import 'package:demo_1/shared/widgets/equipo_icon.dart';
import 'package:flutter/material.dart';

class EquipoDetailByArgument extends StatelessWidget {
  const EquipoDetailByArgument({super.key});

  @override
  Widget build(BuildContext context) {
    //El Modelo viene como un argumento adjunto a la ruta
    final equipo = ModalRoute.of(context)!.settings.arguments as Equipo;
    //Se establece una variable para alojar el TextTheme de la aplicación
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(equipo.id),
        actions: [EquipoIcon(tipo: equipo.tipo, size: 36.0)],
      ),
      body: SizedBox(
        //SizedBox con width infinito para ocupar todo el ancho disponible
        width: double.infinity,
        child: Padding(
          //Establecimiento de márgenes para el contenido
          padding: const EdgeInsets.symmetric(vertical: 25.0, horizontal: 14.0),
          child: Column(
            // Columna para que el contenido sea vertical
            children: [
              //Nombre del equipo con estilo de texto y márgenes
              Padding(
                padding: const EdgeInsets.only(top: 15.0, bottom: 20.0),
                child: Text(equipo.nombre, style: textTheme.headlineMedium),
              ),
              // SizedBox para enmarcar la imagen, con CircleAvatar para hacerla circular
              // y NetworkImage para mostrarla
              SizedBox.square(
                dimension: 180.0,
                child: CircleAvatar(backgroundImage: NetworkImage(equipo.foto)),
              ),
              // IconButton para navegar al detalle usando parámetros
              IconButton(
                onPressed: () => onNavigationByParam(context, equipo),
                icon: Icon(Icons.arrow_forward),
              ),
              Expanded(child: EquipoDetailContent(equipo: equipo)),
            ],
          ),
        ),
      ),
    );
  }
}
