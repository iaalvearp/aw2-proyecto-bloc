import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/busqueda_reservas/busqueda_reservas_bloc.dart';
import '../bloc/busqueda_reservas/busqueda_reservas_estado.dart';
import '../bloc/busqueda_reservas/busqueda_reservas_evento.dart';
import '../repositorios/repositorio_reservas_local.dart';
import 'pantalla_detalle_reserva.dart';

class PantallaBusquedaReservas extends StatelessWidget {
  const PantallaBusquedaReservas({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BusquedaReservasBloc(
        repositorioReservasLocal: context.read<RepositorioReservasLocal>(),
      )..add(const CargarReservasConfirmadas()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Reservas confirmadas')),
        body: BlocBuilder<BusquedaReservasBloc, BusquedaReservasEstado>(
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.all(18),
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText:
                        'Buscar por documento, codigo de vuelo o codigo de reserva',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (valor) => context
                      .read<BusquedaReservasBloc>()
                      .add(CambiarTextoBusqueda(valor)),
                ),
                const SizedBox(height: 16),
                if (state.cargando) const LinearProgressIndicator(),
                Card(
                  elevation: 0,
                  child: Column(
                    children: [
                      const _FilaCabeceraReservas(),
                      const Divider(height: 1),
                      if (state.reservasFiltradas.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(18),
                          child: Text(
                            'No hay reservas confirmadas para mostrar.',
                          ),
                        )
                      else
                        ...state.reservasFiltradas.map(
                          (reserva) => ListTile(
                            title: Text(
                              '${reserva.codigoReserva} | ${reserva.pasajeroCompleto}',
                            ),
                            subtitle: Text(
                              '${reserva.numeroDocumento} | ${reserva.vueloSeleccionado.codigoVuelo} | ${reserva.ruta} | ${reserva.fechaSalida}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PantallaDetalleReserva(
                                  reservaConfirmada: reserva,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'En una version futura se puede implementar un tracker de abandono de reservas para analizar en que paso los usuarios abandonan el proceso, en que dia, horario, clima, precio o ruta ocurre con mayor frecuencia. Esta logica no se implementa en el MVP academico actual.',
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilaCabeceraReservas extends StatelessWidget {
  const _FilaCabeceraReservas();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(Icons.table_chart_outlined),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Codigo de reserva | Pasajero | Documento | Codigo de vuelo | Ruta | Fecha | Estado',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
