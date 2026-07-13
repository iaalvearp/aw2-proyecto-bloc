import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositorios/repositorio_administrador_local.dart';
import 'acceso_administrador_estado.dart';
import 'acceso_administrador_evento.dart';

class AccesoAdministradorBloc
    extends Bloc<AccesoAdministradorEvento, AccesoAdministradorEstado> {
  AccesoAdministradorBloc({
    required RepositorioAdministradorLocal repositorioAdministradorLocal,
  }) : _repositorioAdministradorLocal = repositorioAdministradorLocal,
       super(const AccesoAdministradorEstado.inicial()) {
    on<CambiarUsuarioAdministrador>(
      (event, emit) =>
          emit(state.copyWith(usuario: event.usuario, error: null)),
    );
    on<CambiarContrasenaAdministrador>(
      (event, emit) =>
          emit(state.copyWith(contrasena: event.contrasena, error: null)),
    );
    on<AlternarVisibilidadContrasena>(
      (event, emit) =>
          emit(state.copyWith(contrasenaVisible: !state.contrasenaVisible)),
    );
    on<IniciarSesionAdministrador>(_iniciarSesion);
  }

  final RepositorioAdministradorLocal _repositorioAdministradorLocal;

  Future<void> _iniciarSesion(
    IniciarSesionAdministrador event,
    Emitter<AccesoAdministradorEstado> emit,
  ) async {
    if (state.usuario.trim().isEmpty || state.contrasena.isEmpty) {
      emit(state.copyWith(error: 'Ingresa usuario y contrasena.'));
      return;
    }
    emit(state.copyWith(cargando: true, error: null));
    final credencialesValidas = await _repositorioAdministradorLocal
        .validarCredenciales(
          usuario: state.usuario,
          contrasena: state.contrasena,
        );
    emit(
      state.copyWith(
        cargando: false,
        accesoConcedido: credencialesValidas,
        error: credencialesValidas ? null : 'Credenciales incorrectas.',
      ),
    );
  }
}
