import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'pantallas/pantalla_inicio.dart';
import 'repositorios/repositorio_administrador_local.dart';
import 'repositorios/repositorio_reservas_local.dart';
import 'repositorios/repositorio_vuelos_local.dart';

void main() {
  runApp(const AplicacionAlflyTravel());
}

class AplicacionAlflyTravel extends StatelessWidget {
  const AplicacionAlflyTravel({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => RepositorioVuelosLocal()),
        RepositoryProvider(create: (context) => RepositorioReservasLocal()),
        RepositoryProvider(
          create: (context) => RepositorioAdministradorLocal(),
        ),
      ],
      child: MaterialApp(
        title: 'ALFLY TRAVEL',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0F8B8D),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F7FB),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE0E7EF)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Color(0xFF0F8B8D),
                width: 1.4,
              ),
            ),
          ),
        ),
        home: const PantallaInicio(),
      ),
    );
  }
}
