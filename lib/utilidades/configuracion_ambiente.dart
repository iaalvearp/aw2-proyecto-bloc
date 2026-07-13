enum AmbienteAplicacion { desarrollo, produccion }

class ConfiguracionAmbiente {
  static const ambienteActual = AmbienteAplicacion.desarrollo;

  static bool get usarPersistenciaLocal =>
      ambienteActual == AmbienteAplicacion.desarrollo;

  // En produccion se reemplazaria el repositorio local por un repositorio
  // remoto con API/base de datos real y credenciales seguras.
}
