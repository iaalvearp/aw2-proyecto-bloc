import 'dart:convert';

import 'package:flutter/services.dart';

import '../modelos/datos_vuelo_disponible.dart';
import '../utilidades/expresiones_regulares.dart';

class RepositorioVuelosLocal {
  Future<List<DatosVueloDisponible>> cargarVuelosDisponibles() async {
    final contenidoJson = await rootBundle.loadString(
      'assets/datos/vuelos_iniciales.json',
    );
    final vuelosJson = jsonDecode(contenidoJson) as List<dynamic>;
    final vuelos = vuelosJson
        .map(
          (vueloJson) =>
              DatosVueloDisponible.fromJson(vueloJson as Map<String, dynamic>),
        )
        .toList();

    final codigos = <String>{};
    for (final vuelo in vuelos) {
      if (!ExpresionesRegulares.codigoVuelo.hasMatch(vuelo.codigoVuelo)) {
        throw StateError('Codigo de vuelo invalido: ${vuelo.codigoVuelo}');
      }
      if (!codigos.add(vuelo.codigoVuelo)) {
        throw StateError('Codigo de vuelo repetido: ${vuelo.codigoVuelo}');
      }
    }
    return vuelos;
  }
}
