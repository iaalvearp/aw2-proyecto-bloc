sealed class AccesoAdministradorEvento {
  const AccesoAdministradorEvento();
}

class CambiarUsuarioAdministrador extends AccesoAdministradorEvento {
  const CambiarUsuarioAdministrador(this.usuario);
  final String usuario;
}

class CambiarContrasenaAdministrador extends AccesoAdministradorEvento {
  const CambiarContrasenaAdministrador(this.contrasena);
  final String contrasena;
}

class AlternarVisibilidadContrasena extends AccesoAdministradorEvento {
  const AlternarVisibilidadContrasena();
}

class IniciarSesionAdministrador extends AccesoAdministradorEvento {
  const IniciarSesionAdministrador();
}
