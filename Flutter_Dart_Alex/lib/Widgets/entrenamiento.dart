/// Modelo que guarda los datos de un entrenamiento.
class Entrenamiento {
  /// Nombre del entrenamiento.
  String titulo;

  /// Tipo de entrenamiento (fuerza, cardio, etc.).
  String categoria;

  /// Duración en minutos.
  int minutos;

  /// Indica si es de alta intensidad.
  bool altaIntensidad;

  /// Indica si ya está completado.
  bool completado;

  /// Crea un [Entrenamiento] con sus datos.
  /// @param titulo nombre del entrenamiento.
  /// @param categoria tipo de rutina.
  /// @param minutos duración en minutos.
  /// @param altaIntensidad indica si es de alta intensidad.
  /// @param completado indica si está completado.
  /// @return nueva instancia de [Entrenamiento].
  Entrenamiento({
    required this.titulo,
    required this.categoria,
    required this.minutos,
    this.altaIntensidad = false,
    this.completado = false,
  });
}
