import 'package:flutter/material.dart';

import '../modelos/datos_reserva_vuelo.dart';
import 'pantalla_boleto_reserva.dart';

class PantallaDetalleReserva extends StatelessWidget {
  const PantallaDetalleReserva({super.key, required this.reservaConfirmada});

  final DatosReservaVuelo reservaConfirmada;

  @override
  Widget build(BuildContext context) {
    final vuelo = reservaConfirmada.vueloSeleccionado;
    final detalles = <String, String>{
      'Codigo de reserva': reservaConfirmada.codigoReserva,
      'Pasajero': reservaConfirmada.pasajeroCompleto,
      'Tipo de documento': reservaConfirmada.tipoDocumento,
      'Numero de documento': reservaConfirmada.numeroDocumento,
      'Correo': reservaConfirmada.correoElectronico,
      'Telefono': reservaConfirmada.telefono,
      'RUC': reservaConfirmada.ruc,
      'Codigo de vuelo': vuelo.codigoVuelo,
      'Tipo de vuelo': reservaConfirmada.tipoVuelo,
      'Ruta': reservaConfirmada.ruta,
      'Fecha': reservaConfirmada.fechaSalida,
      'Hora salida': vuelo.horaSalida,
      'Hora llegada': vuelo.horaLlegada,
      'Duracion': vuelo.duracionAproximada,
      'Asiento': reservaConfirmada.asiento,
      'Puerta': reservaConfirmada.puerta,
      'Valor': '\$ ${vuelo.valor.toStringAsFixed(2)}',
      'Estado': reservaConfirmada.estado,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de reserva')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: detalles.entries
                    .map(
                      (detalle) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 170,
                              child: Text(
                                detalle.key,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Expanded(child: Text(detalle.value)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.airplane_ticket_outlined),
            label: const Text('Ver boleto de avion'),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    PantallaBoletoReserva(reservaConfirmada: reservaConfirmada),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
