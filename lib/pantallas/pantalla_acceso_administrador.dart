import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/acceso_administrador/acceso_administrador_bloc.dart';
import '../bloc/acceso_administrador/acceso_administrador_estado.dart';
import '../bloc/acceso_administrador/acceso_administrador_evento.dart';
import '../repositorios/repositorio_administrador_local.dart';
import '../repositorios/repositorio_reservas_local.dart';
import 'pantalla_busqueda_reservas.dart';

class PantallaAccesoAdministrador extends StatelessWidget {
  const PantallaAccesoAdministrador({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AccesoAdministradorBloc(
        repositorioAdministradorLocal: context
            .read<RepositorioAdministradorLocal>(),
      ),
      child: BlocListener<AccesoAdministradorBloc, AccesoAdministradorEstado>(
        listenWhen: (anterior, actual) =>
            !anterior.accesoConcedido && actual.accesoConcedido,
        listener: (context, state) => Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => RepositoryProvider.value(
              value: context.read<RepositorioReservasLocal>(),
              child: const PantallaBusquedaReservas(),
            ),
          ),
        ),
        child: Scaffold(
          appBar: AppBar(title: const Text('Acceso administrador')),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                elevation: 0,
                margin: const EdgeInsets.all(18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child:
                      BlocBuilder<
                        AccesoAdministradorBloc,
                        AccesoAdministradorEstado
                      >(
                        builder: (context, state) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Icon(
                                Icons.admin_panel_settings_outlined,
                                size: 54,
                                color: Color(0xFF0F8B8D),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                decoration: const InputDecoration(
                                  labelText: 'Usuario administrador',
                                ),
                                keyboardType: TextInputType.emailAddress,
                                onChanged: (valor) => context
                                    .read<AccesoAdministradorBloc>()
                                    .add(CambiarUsuarioAdministrador(valor)),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                decoration: InputDecoration(
                                  labelText: 'Contrasena',
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      state.contrasenaVisible
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                    ),
                                    onPressed: () => context
                                        .read<AccesoAdministradorBloc>()
                                        .add(
                                          const AlternarVisibilidadContrasena(),
                                        ),
                                  ),
                                ),
                                obscureText: !state.contrasenaVisible,
                                onChanged: (valor) => context
                                    .read<AccesoAdministradorBloc>()
                                    .add(CambiarContrasenaAdministrador(valor)),
                              ),
                              if (state.error != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    state.error!,
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                icon: const Icon(Icons.login),
                                label: const Text('Iniciar sesion'),
                                onPressed: state.cargando
                                    ? null
                                    : () => context
                                          .read<AccesoAdministradorBloc>()
                                          .add(
                                            const IniciarSesionAdministrador(),
                                          ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Prueba: admin@alfly.travel / 2026',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          );
                        },
                      ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
