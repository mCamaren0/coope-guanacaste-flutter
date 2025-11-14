// Define el contenido que va a gestionar el formulario

abstract class TareaEvent {
  const TareaEvent();
}

class TareaCrearRegistro extends TareaEvent {
  final String titulo;
  final String descripcion;

  const TareaCrearRegistro({required this.titulo, required this.descripcion});
}
