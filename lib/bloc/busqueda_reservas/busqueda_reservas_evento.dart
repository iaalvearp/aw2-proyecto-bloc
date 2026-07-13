import '../../modelos/datos_reserva_vuelo.dart';

sealed class BusquedaReservasEvento {
  const BusquedaReservasEvento();
}

class CargarReservasConfirmadas extends BusquedaReservasEvento {
  const CargarReservasConfirmadas();
}

class CambiarTextoBusqueda extends BusquedaReservasEvento {
  const CambiarTextoBusqueda(this.textoBusqueda);
  final String textoBusqueda;
}

class SeleccionarReservaConfirmada extends BusquedaReservasEvento {
  const SeleccionarReservaConfirmada(this.reservaSeleccionada);
  final DatosReservaVuelo reservaSeleccionada;
}
