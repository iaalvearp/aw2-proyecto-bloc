import '../../modelos/datos_vuelo_disponible.dart';

sealed class ReservaVueloEvento {
  const ReservaVueloEvento();
}

class CambiarTipoVuelo extends ReservaVueloEvento {
  const CambiarTipoVuelo(this.tipoVuelo);
  final String tipoVuelo;
}

class CambiarOrigen extends ReservaVueloEvento {
  const CambiarOrigen(this.ciudadOrigen);
  final String ciudadOrigen;
}

class CambiarDestino extends ReservaVueloEvento {
  const CambiarDestino(this.ciudadDestino);
  final String ciudadDestino;
}

class CambiarFecha extends ReservaVueloEvento {
  const CambiarFecha(this.fechaSalida);
  final String fechaSalida;
}

class SeleccionarVuelo extends ReservaVueloEvento {
  const SeleccionarVuelo(this.vueloSeleccionado);
  final DatosVueloDisponible vueloSeleccionado;
}

class CambiarNombres extends ReservaVueloEvento {
  const CambiarNombres(this.nombres);
  final String nombres;
}

class CambiarApellidos extends ReservaVueloEvento {
  const CambiarApellidos(this.apellidos);
  final String apellidos;
}

class CambiarTipoDocumento extends ReservaVueloEvento {
  const CambiarTipoDocumento(this.tipoDocumento);
  final String tipoDocumento;
}

class CambiarNumeroDocumento extends ReservaVueloEvento {
  const CambiarNumeroDocumento(this.numeroDocumento);
  final String numeroDocumento;
}

class CambiarCorreo extends ReservaVueloEvento {
  const CambiarCorreo(this.correoElectronico);
  final String correoElectronico;
}

class CambiarPrefijoTelefonico extends ReservaVueloEvento {
  const CambiarPrefijoTelefonico(this.prefijoTelefonico);
  final String prefijoTelefonico;
}

class CambiarTelefono extends ReservaVueloEvento {
  const CambiarTelefono(this.telefono);
  final String telefono;
}

class CambiarRuc extends ReservaVueloEvento {
  const CambiarRuc(this.ruc);
  final String ruc;
}

class CambiarPin extends ReservaVueloEvento {
  const CambiarPin(this.pinReserva);
  final String pinReserva;
}

class CambiarConfirmacionPin extends ReservaVueloEvento {
  const CambiarConfirmacionPin(this.confirmacionPinReserva);
  final String confirmacionPinReserva;
}

class AlternarVisibilidadPin extends ReservaVueloEvento {
  const AlternarVisibilidadPin();
}

class AvanzarPasoReserva extends ReservaVueloEvento {
  const AvanzarPasoReserva();
}

class RetrocederPasoReserva extends ReservaVueloEvento {
  const RetrocederPasoReserva();
}

class ConfirmarReservaVuelo extends ReservaVueloEvento {
  const ConfirmarReservaVuelo();
}
