import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';

import '../modelos/datos_reserva_vuelo.dart';
import 'pantalla_inicio.dart';

class PantallaBoletoReserva extends StatelessWidget {
  const PantallaBoletoReserva({super.key, required this.reservaConfirmada});

  final DatosReservaVuelo reservaConfirmada;

  @override
  Widget build(BuildContext context) {
    final vuelo = reservaConfirmada.vueloSeleccionado;
    return Scaffold(
      appBar: AppBar(title: const Text('Boleto generado')),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8FAF6), Color(0xFFFFF7E7)],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.flight_takeoff,
                              color: Color(0xFF0F8B8D),
                              size: 36,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ALFLY TRAVEL',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const Text('BOLETO DE RESERVA / BOARDING PASS'),
                              ],
                            ),
                          ],
                        ),
                        const Divider(height: 32),
                        _LineaBoleto(
                          'Codigo de reserva',
                          reservaConfirmada.codigoReserva,
                        ),
                        _LineaBoleto(
                          'Pasajero',
                          reservaConfirmada.pasajeroCompleto.toUpperCase(),
                        ),
                        _LineaBoleto(
                          'Documento',
                          reservaConfirmada.numeroDocumento,
                        ),
                        _LineaBoleto('Vuelo', vuelo.codigoVuelo),
                        _LineaBoleto(
                          'Tipo de vuelo',
                          reservaConfirmada.tipoVuelo,
                        ),
                        _LineaBoleto(
                          'Ruta',
                          '${vuelo.ciudadOrigen} -> ${vuelo.ciudadDestino}',
                        ),
                        _LineaBoleto(
                          'Fecha de salida',
                          reservaConfirmada.fechaSalida,
                        ),
                        _LineaBoleto('Hora de salida', vuelo.horaSalida),
                        _LineaBoleto('Hora de llegada', vuelo.horaLlegada),
                        _LineaBoleto('Asiento', reservaConfirmada.asiento),
                        _LineaBoleto('Puerta', reservaConfirmada.puerta),
                        _LineaBoleto(
                          'Valor',
                          '\$ ${vuelo.valor.toStringAsFixed(2)}',
                        ),
                        _LineaBoleto('Estado', reservaConfirmada.estado),
                      ],
                    ),
                  ),
                ).animate().fadeIn().scale(begin: const Offset(.98, .98)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      icon: const Icon(Icons.home_outlined),
                      label: const Text('Volver al inicio'),
                      onPressed: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PantallaInicio(),
                        ),
                        (route) => false,
                      ),
                    ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.copy_outlined),
                      label: const Text('Copiar datos basicos'),
                      onPressed: () {
                        final datosBasicos = _crearDatosBasicos(
                          reservaConfirmada,
                        );
                        Clipboard.setData(ClipboardData(text: datosBasicos));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Datos basicos copiados al portapapeles.',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _crearDatosBasicos(DatosReservaVuelo reserva) {
    final vuelo = reserva.vueloSeleccionado;
    return [
      'Codigo de reserva: ${reserva.codigoReserva}',
      'Pasajero: ${reserva.pasajeroCompleto}',
      'Documento: ${reserva.numeroDocumento}',
      'Vuelo: ${vuelo.codigoVuelo}',
      'Ruta: ${vuelo.ciudadOrigen} -> ${vuelo.ciudadDestino}',
      'Fecha de salida: ${reserva.fechaSalida}',
      'Estado: ${reserva.estado}',
    ].join('\n');
  }
}

class _LineaBoleto extends StatelessWidget {
  const _LineaBoleto(this.etiqueta, this.valor);
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 170,
            child: Text(
              '$etiqueta:',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(child: Text(valor)),
        ],
      ),
    );
  }
}
