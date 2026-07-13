import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modelos/datos_reserva_vuelo.dart';

class RepositorioReservasLocal {
  static const String _claveReservas = 'reservas_confirmadas_alfly';

  Future<List<DatosReservaVuelo>> cargarReservasConfirmadas() async {
    final preferencias = await SharedPreferences.getInstance();
    final reservasGuardadas = preferencias.getString(_claveReservas);
    final contenidoJson =
        reservasGuardadas ??
        await rootBundle.loadString('assets/datos/reservas_iniciales.json');
    final reservasJson = jsonDecode(contenidoJson) as List<dynamic>;
    final reservas = reservasJson
        .map(
          (reservaJson) =>
              DatosReservaVuelo.fromJson(reservaJson as Map<String, dynamic>),
        )
        .toList();
    return _quitarReservasDuplicadas(reservas);
  }

  Future<void> guardarReservaConfirmada(
    DatosReservaVuelo reservaConfirmada,
  ) async {
    final reservas = await cargarReservasConfirmadas();
    final documentoNuevo = reservaConfirmada.numeroDocumento
        .trim()
        .toUpperCase();
    final codigoNuevo = reservaConfirmada.codigoReserva.trim().toUpperCase();

    final documentoRepetido = reservas.any(
      (reserva) =>
          reserva.numeroDocumento.trim().toUpperCase() == documentoNuevo,
    );
    if (documentoRepetido) {
      throw StateError(
        'Ya existe una reserva confirmada con este numero de documento.',
      );
    }

    final codigoRepetido = reservas.any(
      (reserva) => reserva.codigoReserva.trim().toUpperCase() == codigoNuevo,
    );
    if (codigoRepetido) {
      throw StateError(
        'Ya existe una reserva confirmada con este codigo de reserva.',
      );
    }

    final reservasActualizadas = [...reservas, reservaConfirmada];
    await guardarReservasConfirmadas(reservasActualizadas);
  }

  Future<bool> existeReservaConfirmadaConDocumento(
    String numeroDocumento,
  ) async {
    final documentoBuscado = numeroDocumento.trim().toUpperCase();
    final reservas = await cargarReservasConfirmadas();
    return reservas.any(
      (reserva) =>
          reserva.numeroDocumento.trim().toUpperCase() == documentoBuscado,
    );
  }

  Future<DatosReservaVuelo?> buscarReservaConfirmadaParaBoleto({
    required String criterioBusqueda,
    required String valorBusqueda,
    required String pinReserva,
  }) async {
    final reservas = await cargarReservasConfirmadas();
    final valorNormalizado = valorBusqueda.trim().toUpperCase();
    final pinNormalizado = pinReserva.trim();

    for (final reserva in reservas) {
      if (!reserva.estado.toLowerCase().contains('confirmada')) continue;
      if (reserva.pinReserva != pinNormalizado) continue;

      final coincide = switch (criterioBusqueda) {
        'Documento' =>
          reserva.numeroDocumento.trim().toUpperCase() == valorNormalizado,
        'Codigo de vuelo' =>
          reserva.vueloSeleccionado.codigoVuelo.trim().toUpperCase() ==
              valorNormalizado,
        'Codigo de reserva' =>
          reserva.codigoReserva.trim().toUpperCase() == valorNormalizado,
        _ => false,
      };
      if (coincide) return reserva;
    }
    return null;
  }

  Future<void> guardarReservasConfirmadas(
    List<DatosReservaVuelo> reservasConfirmadas,
  ) async {
    final preferencias = await SharedPreferences.getInstance();
    final contenidoJson = jsonEncode(
      reservasConfirmadas.map((reserva) => reserva.toJson()).toList(),
    );
    await preferencias.setString(_claveReservas, contenidoJson);
  }

  List<DatosReservaVuelo> _quitarReservasDuplicadas(
    List<DatosReservaVuelo> reservas,
  ) {
    final codigosUsados = <String>{};
    final documentosUsados = <String>{};
    final reservasUnicas = <DatosReservaVuelo>[];

    for (final reserva in reservas) {
      final codigo = reserva.codigoReserva.trim().toUpperCase();
      final documento = reserva.numeroDocumento.trim().toUpperCase();
      if (codigosUsados.contains(codigo) ||
          documentosUsados.contains(documento)) {
        continue;
      }
      codigosUsados.add(codigo);
      documentosUsados.add(documento);
      reservasUnicas.add(reserva);
    }

    return reservasUnicas;
  }
}
