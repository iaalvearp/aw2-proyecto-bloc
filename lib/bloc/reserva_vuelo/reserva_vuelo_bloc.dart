import 'package:flutter_bloc/flutter_bloc.dart';

import '../../modelos/datos_reserva_vuelo.dart';
import '../../modelos/datos_vuelo_disponible.dart';
import '../../repositorios/repositorio_reservas_local.dart';
import '../../utilidades/expresiones_regulares.dart';
import '../../utilidades/generador_codigo_reserva.dart';
import '../../utilidades/generador_datos_boleto.dart';
import 'reserva_vuelo_estado.dart';
import 'reserva_vuelo_evento.dart';

class ReservaVueloBloc extends Bloc<ReservaVueloEvento, ReservaVueloEstado> {
  ReservaVueloBloc({
    required List<DatosVueloDisponible> vuelosDisponibles,
    required RepositorioReservasLocal repositorioReservasLocal,
  }) : _repositorioReservasLocal = repositorioReservasLocal,
       super(ReservaVueloEstado.inicial(vuelosDisponibles)) {
    on<CambiarTipoVuelo>(_cambiarTipoVuelo);
    on<CambiarOrigen>(_cambiarOrigen);
    on<CambiarDestino>(
      (event, emit) => emit(
        state.copyWith(
          ciudadDestino: event.ciudadDestino,
          vueloSeleccionado: null,
        ),
      ),
    );
    on<CambiarFecha>(
      (event, emit) => emit(state.copyWith(fechaSalida: event.fechaSalida)),
    );
    on<SeleccionarVuelo>(
      (event, emit) =>
          emit(state.copyWith(vueloSeleccionado: event.vueloSeleccionado)),
    );
    on<CambiarNombres>(
      (event, emit) => emit(state.copyWith(nombres: event.nombres)),
    );
    on<CambiarApellidos>(
      (event, emit) => emit(state.copyWith(apellidos: event.apellidos)),
    );
    on<CambiarTipoDocumento>(_cambiarTipoDocumento);
    on<CambiarNumeroDocumento>(
      (event, emit) =>
          emit(state.copyWith(numeroDocumento: event.numeroDocumento)),
    );
    on<CambiarCorreo>(
      (event, emit) =>
          emit(state.copyWith(correoElectronico: event.correoElectronico)),
    );
    on<CambiarPrefijoTelefonico>(
      (event, emit) =>
          emit(state.copyWith(prefijoTelefonico: event.prefijoTelefonico)),
    );
    on<CambiarTelefono>(
      (event, emit) => emit(state.copyWith(telefono: event.telefono)),
    );
    on<CambiarRuc>((event, emit) => emit(state.copyWith(ruc: event.ruc)));
    on<CambiarPin>(
      (event, emit) => emit(state.copyWith(pinReserva: event.pinReserva)),
    );
    on<CambiarConfirmacionPin>(
      (event, emit) => emit(
        state.copyWith(confirmacionPinReserva: event.confirmacionPinReserva),
      ),
    );
    on<AlternarVisibilidadPin>(
      (event, emit) => emit(state.copyWith(pinVisible: !state.pinVisible)),
    );
    on<AvanzarPasoReserva>(_avanzarPaso);
    on<RetrocederPasoReserva>(
      (event, emit) => emit(
        state.copyWith(
          pasoActual: state.pasoActual > 0 ? state.pasoActual - 1 : 0,
          erroresValidacion: const {},
        ),
      ),
    );
    on<ConfirmarReservaVuelo>(_confirmarReserva);
  }

  final RepositorioReservasLocal _repositorioReservasLocal;

  void _cambiarTipoVuelo(
    CambiarTipoVuelo event,
    Emitter<ReservaVueloEstado> emit,
  ) {
    emit(
      state.copyWith(
        tipoVuelo: event.tipoVuelo,
        ciudadOrigen: '',
        ciudadDestino: '',
        vueloSeleccionado: null,
      ),
    );
  }

  void _cambiarOrigen(CambiarOrigen event, Emitter<ReservaVueloEstado> emit) {
    emit(
      state.copyWith(
        ciudadOrigen: event.ciudadOrigen,
        ciudadDestino: '',
        vueloSeleccionado: null,
      ),
    );
  }

  void _cambiarTipoDocumento(
    CambiarTipoDocumento event,
    Emitter<ReservaVueloEstado> emit,
  ) {
    emit(
      state.copyWith(tipoDocumento: event.tipoDocumento, numeroDocumento: ''),
    );
  }

  void _avanzarPaso(
    AvanzarPasoReserva event,
    Emitter<ReservaVueloEstado> emit,
  ) {
    final errores = _validarPaso(state.pasoActual);
    if (errores.isNotEmpty) {
      emit(state.copyWith(erroresValidacion: errores));
      return;
    }
    emit(
      state.copyWith(
        pasoActual: state.pasoActual < 4 ? state.pasoActual + 1 : 4,
        erroresValidacion: const {},
      ),
    );
  }

  Future<void> _confirmarReserva(
    ConfirmarReservaVuelo event,
    Emitter<ReservaVueloEstado> emit,
  ) async {
    final errores = _validarPaso(4);
    if (errores.isNotEmpty) {
      emit(state.copyWith(erroresValidacion: errores));
      return;
    }

    emit(state.copyWith(cargando: true, erroresValidacion: const {}));
    final reservasExistentes = await _repositorioReservasLocal
        .cargarReservasConfirmadas();
    final documentoDuplicado = await _repositorioReservasLocal
        .existeReservaConfirmadaConDocumento(state.numeroDocumento);
    if (documentoDuplicado) {
      emit(
        state.copyWith(
          cargando: false,
          erroresValidacion: const {
            'numeroDocumento':
                'Ya existe una reserva confirmada con este numero de documento.',
          },
        ),
      );
      return;
    }

    final codigoReserva = GeneradorCodigoReserva.generarCodigoUnico(
      reservasExistentes.map((reserva) => reserva.codigoReserva).toSet(),
    );

    final reservaConfirmada = DatosReservaVuelo(
      codigoReserva: codigoReserva,
      tipoVuelo: state.tipoVuelo,
      fechaSalida: state.fechaSalida,
      vueloSeleccionado: state.vueloSeleccionado!,
      nombres: state.nombres.trim(),
      apellidos: state.apellidos.trim(),
      tipoDocumento: state.tipoDocumento,
      numeroDocumento: state.numeroDocumento.trim().toUpperCase(),
      correoElectronico: state.correoElectronico.trim(),
      prefijoTelefonico: state.prefijoTelefonico,
      telefono: '${state.prefijoTelefonico} ${state.telefono.trim()}',
      ruc: state.ruc.trim(),
      pinReserva: state.pinReserva,
      asiento: GeneradorDatosBoleto.generarAsiento(),
      puerta: GeneradorDatosBoleto.generarPuerta(),
      estado: 'Reserva confirmada',
    );

    await _repositorioReservasLocal.guardarReservaConfirmada(reservaConfirmada);
    emit(state.copyWith(cargando: false, reservaConfirmada: reservaConfirmada));
  }

  Map<String, String> _validarPaso(int paso) {
    final errores = <String, String>{};
    if (paso == 0) {
      if (state.ciudadOrigen.isEmpty) {
        errores['ciudadOrigen'] = 'Selecciona el origen.';
      }
      if (state.ciudadDestino.isEmpty) {
        errores['ciudadDestino'] = 'Selecciona el destino.';
      }
      if (state.fechaSalida.isEmpty) {
        errores['fechaSalida'] = 'Selecciona la fecha.';
      }
    }
    if (paso == 1) {
      final vuelo = state.vueloSeleccionado;
      if (vuelo == null) {
        errores['vuelo'] = 'Selecciona un vuelo disponible.';
      } else if (!ExpresionesRegulares.codigoVuelo.hasMatch(
        vuelo.codigoVuelo,
      )) {
        errores['vuelo'] =
            'El codigo de vuelo no cumple el formato AF-AAA-BBB-001.';
      }
    }
    if (paso == 2) {
      if (state.nombres.trim().isEmpty) {
        errores['nombres'] = 'Ingresa los nombres.';
      }
      if (state.apellidos.trim().isEmpty) {
        errores['apellidos'] = 'Ingresa los apellidos.';
      }
      final documento = state.numeroDocumento.trim();
      if (state.tipoDocumento == 'Cedula' &&
          !ExpresionesRegulares.cedula.hasMatch(documento)) {
        errores['numeroDocumento'] = 'La cedula debe tener 10 digitos.';
      }
      if (state.tipoDocumento == 'Pasaporte' &&
          !ExpresionesRegulares.pasaporte.hasMatch(documento)) {
        errores['numeroDocumento'] =
            'El pasaporte debe tener 6 a 12 caracteres.';
      }
    }
    if (paso == 3) {
      if (!ExpresionesRegulares.email.hasMatch(
        state.correoElectronico.trim(),
      )) {
        errores['correoElectronico'] = 'Ingresa un correo valido.';
      }
      if (state.telefono.replaceAll(RegExp(r'\D'), '').length != 9) {
        errores['telefono'] = 'Ingresa un telefono nacional de 9 digitos.';
      }
      if (!ExpresionesRegulares.ruc.hasMatch(state.ruc.trim())) {
        errores['ruc'] = 'El RUC debe tener 13 digitos.';
      }
    }
    if (paso == 4) {
      if (!ExpresionesRegulares.pinCuatroDigitos.hasMatch(state.pinReserva)) {
        errores['pinReserva'] = 'El PIN debe tener exactamente 4 digitos.';
      }
      if (state.pinReserva != state.confirmacionPinReserva) {
        errores['confirmacionPinReserva'] = 'Los PIN deben coincidir.';
      }
    }
    return errores;
  }
}
