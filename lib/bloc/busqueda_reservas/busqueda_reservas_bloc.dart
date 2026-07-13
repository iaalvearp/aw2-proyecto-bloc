import 'package:flutter_bloc/flutter_bloc.dart';

import '../../modelos/datos_reserva_vuelo.dart';
import '../../repositorios/repositorio_reservas_local.dart';
import 'busqueda_reservas_estado.dart';
import 'busqueda_reservas_evento.dart';

class BusquedaReservasBloc
    extends Bloc<BusquedaReservasEvento, BusquedaReservasEstado> {
  BusquedaReservasBloc({
    required RepositorioReservasLocal repositorioReservasLocal,
  }) : _repositorioReservasLocal = repositorioReservasLocal,
       super(const BusquedaReservasEstado.inicial()) {
    on<CargarReservasConfirmadas>(_cargarReservasConfirmadas);
    on<CambiarTextoBusqueda>(_cambiarTextoBusqueda);
    on<SeleccionarReservaConfirmada>(
      (event, emit) =>
          emit(state.copyWith(reservaSeleccionada: event.reservaSeleccionada)),
    );
  }

  final RepositorioReservasLocal _repositorioReservasLocal;

  Future<void> _cargarReservasConfirmadas(
    CargarReservasConfirmadas event,
    Emitter<BusquedaReservasEstado> emit,
  ) async {
    emit(state.copyWith(cargando: true));
    final reservas = await _repositorioReservasLocal
        .cargarReservasConfirmadas();
    final reservasConfirmadas = reservas
        .where((reserva) => reserva.estado.toLowerCase().contains('confirmada'))
        .toList();
    emit(
      state.copyWith(
        reservasConfirmadas: reservasConfirmadas,
        reservasFiltradas: _filtrarReservas(
          reservasConfirmadas,
          state.textoBusqueda,
        ),
        cargando: false,
      ),
    );
  }

  void _cambiarTextoBusqueda(
    CambiarTextoBusqueda event,
    Emitter<BusquedaReservasEstado> emit,
  ) {
    emit(
      state.copyWith(
        textoBusqueda: event.textoBusqueda,
        reservasFiltradas: _filtrarReservas(
          state.reservasConfirmadas,
          event.textoBusqueda,
        ),
      ),
    );
  }

  List<DatosReservaVuelo> _filtrarReservas(
    List<DatosReservaVuelo> reservas,
    String textoBusqueda,
  ) {
    final textoNormalizado = textoBusqueda.trim().toLowerCase();
    if (textoNormalizado.isEmpty) return reservas;
    return reservas.where((reserva) {
      return reserva.numeroDocumento.toLowerCase().contains(textoNormalizado) ||
          reserva.codigoReserva.toLowerCase().contains(textoNormalizado) ||
          reserva.vueloSeleccionado.codigoVuelo.toLowerCase().contains(
            textoNormalizado,
          );
    }).toList();
  }
}
