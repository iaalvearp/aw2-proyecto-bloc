import '../../modelos/datos_reserva_vuelo.dart';

class BusquedaReservasEstado {
  const BusquedaReservasEstado({
    required this.reservasConfirmadas,
    required this.reservasFiltradas,
    required this.textoBusqueda,
    required this.cargando,
    this.reservaSeleccionada,
  });

  const BusquedaReservasEstado.inicial()
    : reservasConfirmadas = const [],
      reservasFiltradas = const [],
      textoBusqueda = '',
      cargando = false,
      reservaSeleccionada = null;

  final List<DatosReservaVuelo> reservasConfirmadas;
  final List<DatosReservaVuelo> reservasFiltradas;
  final String textoBusqueda;
  final bool cargando;
  final DatosReservaVuelo? reservaSeleccionada;

  BusquedaReservasEstado copyWith({
    List<DatosReservaVuelo>? reservasConfirmadas,
    List<DatosReservaVuelo>? reservasFiltradas,
    String? textoBusqueda,
    bool? cargando,
    DatosReservaVuelo? reservaSeleccionada,
  }) {
    return BusquedaReservasEstado(
      reservasConfirmadas: reservasConfirmadas ?? this.reservasConfirmadas,
      reservasFiltradas: reservasFiltradas ?? this.reservasFiltradas,
      textoBusqueda: textoBusqueda ?? this.textoBusqueda,
      cargando: cargando ?? this.cargando,
      reservaSeleccionada: reservaSeleccionada ?? this.reservaSeleccionada,
    );
  }
}
