import '../modelos/datos_administrador.dart';

class RepositorioAdministradorLocal {
  static const DatosAdministrador administradorPrueba = DatosAdministrador(
    usuario: 'admin@alfly.travel',
    contrasena: '2026',
  );

  Future<bool> validarCredenciales({
    required String usuario,
    required String contrasena,
  }) async {
    return usuario.trim() == administradorPrueba.usuario &&
        contrasena == administradorPrueba.contrasena;
  }
}
