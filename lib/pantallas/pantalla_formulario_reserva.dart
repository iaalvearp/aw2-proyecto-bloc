import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/reserva_vuelo/reserva_vuelo_bloc.dart';
import '../bloc/reserva_vuelo/reserva_vuelo_estado.dart';
import '../bloc/reserva_vuelo/reserva_vuelo_evento.dart';
import '../datos/base_datos_simulada.dart';
import '../utilidades/formateadores_entrada.dart';
import 'pantalla_boleto_reserva.dart';

class PantallaFormularioReserva extends StatelessWidget {
  const PantallaFormularioReserva({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReservaVueloBloc, ReservaVueloEstado>(
      listenWhen: (anterior, actual) =>
          anterior.reservaConfirmada != actual.reservaConfirmada,
      listener: (context, state) {
        final reserva = state.reservaConfirmada;
        if (reserva != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => PantallaBoletoReserva(reservaConfirmada: reserva),
            ),
          );
        }
      },
      child: BlocBuilder<ReservaVueloBloc, ReservaVueloEstado>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text('Nueva reserva')),
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFF5FFFC), Color(0xFFF7F4FF)],
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 980),
                  child: ListView(
                    padding: const EdgeInsets.all(18),
                    children: [
                      _IndicadorPasos(pasoActual: state.pasoActual),
                      const SizedBox(height: 16),
                      Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: _contenidoPaso(
                            context,
                            state,
                          ).animate().fadeIn().slideX(begin: .03),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (state.erroresValidacion.isNotEmpty)
                        _CajaErrores(
                          errores: state.erroresValidacion.values.toList(),
                        ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          OutlinedButton.icon(
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Anterior'),
                            onPressed: state.pasoActual == 0
                                ? null
                                : () => context.read<ReservaVueloBloc>().add(
                                    const RetrocederPasoReserva(),
                                  ),
                          ),
                          const Spacer(),
                          FilledButton.icon(
                            icon: Icon(
                              state.pasoActual == 4
                                  ? Icons.check_circle_outline
                                  : Icons.arrow_forward,
                            ),
                            label: Text(
                              state.pasoActual == 4
                                  ? 'Confirmar reserva'
                                  : 'Siguiente',
                            ),
                            onPressed: state.cargando
                                ? null
                                : () => context.read<ReservaVueloBloc>().add(
                                    state.pasoActual == 4
                                        ? const ConfirmarReservaVuelo()
                                        : const AvanzarPasoReserva(),
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _contenidoPaso(BuildContext context, ReservaVueloEstado state) {
    return switch (state.pasoActual) {
      0 => _PasoDatosViaje(state: state),
      1 => _PasoSeleccionVuelo(state: state),
      2 => _PasoDatosPasajero(state: state),
      3 => _PasoContactoFacturacion(state: state),
      _ => _PasoSeguridadConfirmacion(state: state),
    };
  }
}

class _IndicadorPasos extends StatelessWidget {
  const _IndicadorPasos({required this.pasoActual});

  final int pasoActual;

  @override
  Widget build(BuildContext context) {
    final etiquetas = ['Viaje', 'Vuelo', 'Pasajero', 'Contacto', 'PIN'];
    return Row(
      children: List.generate(etiquetas.length, (indice) {
        final activo = indice <= pasoActual;
        return Expanded(
          child: Column(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: activo
                    ? const Color(0xFF0F8B8D)
                    : const Color(0xFFD9E3EA),
                child: Text(
                  '${indice + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 6),
              Text(etiquetas[indice], textAlign: TextAlign.center),
            ],
          ),
        );
      }),
    );
  }
}

class _PasoDatosViaje extends StatelessWidget {
  const _PasoDatosViaje({required this.state});
  final ReservaVueloEstado state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TituloPaso(icon: Icons.public, titulo: 'Paso 1: Datos del viaje'),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(
              value: 'Nacional',
              label: Text('Nacional'),
              icon: Icon(Icons.flag_outlined),
            ),
            ButtonSegment(
              value: 'Internacional',
              label: Text('Internacional'),
              icon: Icon(Icons.language),
            ),
          ],
          selected: {state.tipoVuelo},
          onSelectionChanged: (seleccion) => context
              .read<ReservaVueloBloc>()
              .add(CambiarTipoVuelo(seleccion.first)),
        ),
        const SizedBox(height: 16),
        _CampoDesplegable(
          etiqueta: 'Ciudad de origen',
          valor: state.ciudadOrigen.isEmpty ? null : state.ciudadOrigen,
          opciones: state.ciudadesOrigen,
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarOrigen(valor ?? '')),
        ),
        const SizedBox(height: 12),
        _CampoDesplegable(
          etiqueta: 'Ciudad de destino',
          valor: state.ciudadDestino.isEmpty ? null : state.ciudadDestino,
          opciones: state.ciudadesDestino,
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarDestino(valor ?? '')),
        ),
        const SizedBox(height: 12),
        TextField(
          readOnly: true,
          decoration: const InputDecoration(
            labelText: 'Fecha de salida',
            suffixIcon: Icon(Icons.calendar_month),
          ),
          controller: TextEditingController(text: state.fechaSalida),
          onTap: () async {
            final fecha = await showDatePicker(
              context: context,
              initialDate: DateTime(2026, 7, 20),
              firstDate: DateTime(2026, 7, 13),
              lastDate: DateTime(2027, 12, 31),
            );
            if (fecha != null && context.mounted) {
              final textoFecha =
                  '${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}/${fecha.year}';
              context.read<ReservaVueloBloc>().add(CambiarFecha(textoFecha));
            }
          },
        ),
      ],
    );
  }
}

class _PasoSeleccionVuelo extends StatelessWidget {
  const _PasoSeleccionVuelo({required this.state});
  final ReservaVueloEstado state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TituloPaso(icon: Icons.flight, titulo: 'Paso 2: Seleccion del vuelo'),
        if (state.vuelosFiltrados.isEmpty)
          const Text('No hay vuelos para la ruta seleccionada.')
        else
          ...state.vuelosFiltrados.map((vuelo) {
            final seleccionado =
                state.vueloSeleccionado?.codigoVuelo == vuelo.codigoVuelo;
            return Card(
              color: seleccionado ? const Color(0xFFE6F7F3) : Colors.white,
              child: ListTile(
                leading: const Icon(Icons.airplane_ticket_outlined),
                title: Text(vuelo.codigoVuelo),
                subtitle: Text(
                  '${vuelo.horaSalida} - ${vuelo.horaLlegada} | ${vuelo.duracionAproximada}',
                ),
                trailing: Text('\$ ${vuelo.valor.toStringAsFixed(2)}'),
                onTap: () => context.read<ReservaVueloBloc>().add(
                  SeleccionarVuelo(vuelo),
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _PasoDatosPasajero extends StatelessWidget {
  const _PasoDatosPasajero({required this.state});
  final ReservaVueloEstado state;

  @override
  Widget build(BuildContext context) {
    final esCedula = state.tipoDocumento == 'Cedula';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TituloPaso(
          icon: Icons.person_outline,
          titulo: 'Paso 3: Datos del pasajero',
        ),
        TextField(
          decoration: const InputDecoration(labelText: 'Nombres'),
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarNombres(valor)),
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(labelText: 'Apellidos'),
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarApellidos(valor)),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              width: 160,
              child: DropdownButtonFormField<String>(
                initialValue: state.tipoDocumento,
                decoration: const InputDecoration(labelText: 'Documento'),
                items: const [
                  DropdownMenuItem(value: 'Cedula', child: Text('Cedula')),
                  DropdownMenuItem(
                    value: 'Pasaporte',
                    child: Text('Pasaporte'),
                  ),
                ],
                onChanged: (valor) => context.read<ReservaVueloBloc>().add(
                  CambiarTipoDocumento(valor ?? 'Cedula'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: esCedula ? 'Ej: 0923456789' : 'Ej: A12345678',
                ),
                keyboardType: esCedula
                    ? TextInputType.number
                    : TextInputType.text,
                inputFormatters: [
                  esCedula
                      ? FormateadoresEntrada.soloDigitos
                      : FormateadoresEntrada.pasaporte,
                  LengthLimitingTextInputFormatter(esCedula ? 10 : 12),
                ],
                onChanged: (valor) => context.read<ReservaVueloBloc>().add(
                  CambiarNumeroDocumento(valor),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PasoContactoFacturacion extends StatelessWidget {
  const _PasoContactoFacturacion({required this.state});
  final ReservaVueloEstado state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TituloPaso(
          icon: Icons.contact_mail_outlined,
          titulo: 'Paso 4: Contacto y facturacion',
        ),
        TextField(
          decoration: const InputDecoration(labelText: 'Correo electronico'),
          keyboardType: TextInputType.emailAddress,
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarCorreo(valor)),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              width: 210,
              child: DropdownButtonFormField<String>(
                initialValue: state.prefijoTelefonico,
                decoration: const InputDecoration(labelText: 'Prefijo'),
                items: BaseDatosSimulada.codigosTelefono
                    .map(
                      (codigo) => DropdownMenuItem(
                        value: codigo.codigo,
                        child: Text('${codigo.pais} ${codigo.codigo}'),
                      ),
                    )
                    .toList(),
                onChanged: (valor) => context.read<ReservaVueloBloc>().add(
                  CambiarPrefijoTelefonico(valor ?? '+593'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: const InputDecoration(labelText: 'Telefono'),
                keyboardType: TextInputType.phone,
                inputFormatters: [FormateadoresEntrada.telefono],
                onChanged: (valor) => context.read<ReservaVueloBloc>().add(
                  CambiarTelefono(valor),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(labelText: 'RUC para factura'),
          keyboardType: TextInputType.number,
          inputFormatters: [
            FormateadoresEntrada.soloDigitos,
            LengthLimitingTextInputFormatter(13),
          ],
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarRuc(valor)),
        ),
      ],
    );
  }
}

class _PasoSeguridadConfirmacion extends StatelessWidget {
  const _PasoSeguridadConfirmacion({required this.state});
  final ReservaVueloEstado state;

  @override
  Widget build(BuildContext context) {
    final vuelo = state.vueloSeleccionado;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TituloPaso(
          icon: Icons.lock_outline,
          titulo: 'Paso 5: Seguridad y confirmacion',
        ),
        TextField(
          decoration: InputDecoration(
            labelText: 'PIN de reserva',
            suffixIcon: IconButton(
              icon: Icon(
                state.pinVisible ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () => context.read<ReservaVueloBloc>().add(
                const AlternarVisibilidadPin(),
              ),
            ),
          ),
          obscureText: !state.pinVisible,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FormateadoresEntrada.pinReserva,
            LengthLimitingTextInputFormatter(4),
          ],
          onChanged: (valor) =>
              context.read<ReservaVueloBloc>().add(CambiarPin(valor)),
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(
            labelText: 'Confirmar PIN de reserva',
          ),
          obscureText: !state.pinVisible,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FormateadoresEntrada.pinReserva,
            LengthLimitingTextInputFormatter(4),
          ],
          onChanged: (valor) => context.read<ReservaVueloBloc>().add(
            CambiarConfirmacionPin(valor),
          ),
        ),
        const SizedBox(height: 18),
        if (vuelo != null)
          _ResumenReserva(
            lineas: [
              'Pasajero: ${state.nombres} ${state.apellidos}',
              'Documento: ${state.numeroDocumento}',
              'Vuelo: ${vuelo.codigoVuelo}',
              'Ruta: ${vuelo.ciudadOrigen} -> ${vuelo.ciudadDestino}',
              'Fecha: ${state.fechaSalida}',
              'Telefono: ${state.prefijoTelefonico} ${state.telefono}',
              'Valor: \$ ${vuelo.valor.toStringAsFixed(2)}',
            ],
          ),
      ],
    );
  }
}

class _TituloPaso extends StatelessWidget {
  const _TituloPaso({required this.icon, required this.titulo});
  final IconData icon;
  final String titulo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF0F8B8D)),
          const SizedBox(width: 10),
          Text(
            titulo,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _CampoDesplegable extends StatelessWidget {
  const _CampoDesplegable({
    required this.etiqueta,
    required this.valor,
    required this.opciones,
    required this.onChanged,
  });

  final String etiqueta;
  final String? valor;
  final List<String> opciones;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: opciones.contains(valor) ? valor : null,
      decoration: InputDecoration(labelText: etiqueta),
      items: opciones
          .map((opcion) => DropdownMenuItem(value: opcion, child: Text(opcion)))
          .toList(),
      onChanged: opciones.isEmpty ? null : onChanged,
    );
  }
}

class _CajaErrores extends StatelessWidget {
  const _CajaErrores({required this.errores});
  final List<String> errores;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF1F0),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: errores.map((error) => Text('• $error')).toList(),
        ),
      ),
    );
  }
}

class _ResumenReserva extends StatelessWidget {
  const _ResumenReserva({required this.lineas});
  final List<String> lineas;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF0F8FF),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lineas
              .map(
                (linea) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Text(linea),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
