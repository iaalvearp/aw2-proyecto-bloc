class AccesoAdministradorEstado {
  const AccesoAdministradorEstado({
    required this.usuario,
    required this.contrasena,
    required this.contrasenaVisible,
    required this.accesoConcedido,
    required this.cargando,
    this.error,
  });

  const AccesoAdministradorEstado.inicial()
    : usuario = '',
      contrasena = '',
      contrasenaVisible = false,
      accesoConcedido = false,
      cargando = false,
      error = null;

  final String usuario;
  final String contrasena;
  final bool contrasenaVisible;
  final bool accesoConcedido;
  final bool cargando;
  final String? error;

  AccesoAdministradorEstado copyWith({
    String? usuario,
    String? contrasena,
    bool? contrasenaVisible,
    bool? accesoConcedido,
    bool? cargando,
    Object? error = _sinCambio,
  }) {
    return AccesoAdministradorEstado(
      usuario: usuario ?? this.usuario,
      contrasena: contrasena ?? this.contrasena,
      contrasenaVisible: contrasenaVisible ?? this.contrasenaVisible,
      accesoConcedido: accesoConcedido ?? this.accesoConcedido,
      cargando: cargando ?? this.cargando,
      error: error == _sinCambio ? this.error : error as String?,
    );
  }

  static const Object _sinCambio = Object();
}
