abstract class TareaState {
  const TareaState();
}

// El nombre de la clase hace referencia al concepto a gestionar
// en este caso un Tarea y la gestión de su estado

class TareaInit extends TareaState {
  const TareaInit();
}

class TareaLoading extends TareaState {
  // Mientras va creando el registro
  const TareaLoading();
}

class TareaCreated extends TareaState {
  // Cuando el registro ha sido creado
  const TareaCreated();
}

class TareaError extends TareaState {
  // Cuando ocurre un error
  final String message;

  const TareaError(this.message);
}
