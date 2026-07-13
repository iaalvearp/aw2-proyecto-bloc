import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/reserva_vuelo/reserva_vuelo_bloc.dart';
import '../modelos/datos_vuelo_disponible.dart';
import '../repositorios/repositorio_reservas_local.dart';
import '../repositorios/repositorio_vuelos_local.dart';
import '../utilidades/expresiones_regulares.dart';
import '../utilidades/formateadores_entrada.dart';
import 'pantalla_acceso_administrador.dart';
import 'pantalla_boleto_reserva.dart';
import 'pantalla_formulario_reserva.dart';

class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  bool mostrarConsultaBoleto = false;
  bool pinConsultaVisible = false;
  String criterioBusqueda = 'Documento';
  final TextEditingController controladorValorBusqueda =
      TextEditingController();
  final TextEditingController controladorPinConsulta = TextEditingController();

  @override
  void dispose() {
    controladorValorBusqueda.dispose();
    controladorPinConsulta.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<DatosVueloDisponible>>(
      future: context.read<RepositorioVuelosLocal>().cargarVuelosDisponibles(),
      builder: (context, snapshot) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('ALFLY TRAVEL'),
            actions: [
              IconButton(
                tooltip: 'Administrador',
                icon: const Icon(Icons.admin_panel_settings_outlined),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PantallaAccesoAdministrador(),
                  ),
                ),
              ),
            ],
          ),
          body: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFE9FAF7),
                  Color(0xFFF6F0FF),
                  Color(0xFFFFFBF2),
                ],
              ),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  shrinkWrap: true,
                  children: [
                    const Icon(
                      Icons.flight_takeoff,
                      size: 72,
                      color: Color(0xFF0F8B8D),
                    ).animate().fadeIn().slideY(begin: .2),
                    const SizedBox(height: 18),
                    Text(
                      'ALFLY TRAVEL',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF17324D),
                      ),
                    ).animate().fadeIn(delay: 100.ms),
                    const SizedBox(height: 12),
                    Text(
                      'Reserva simulada de boletos aereos nacionales e internacionales.',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF41566B),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          icon: const Icon(Icons.airplane_ticket_outlined),
                          label: const Text('Crear reserva'),
                          onPressed: snapshot.hasData
                              ? () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider(
                                      create: (_) => ReservaVueloBloc(
                                        vuelosDisponibles: snapshot.data!,
                                        repositorioReservasLocal: context
                                            .read<RepositorioReservasLocal>(),
                                      ),
                                      child: const PantallaFormularioReserva(),
                                    ),
                                  ),
                                )
                              : null,
                        ),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.confirmation_number_outlined),
                          label: const Text('Ver boleto'),
                          onPressed: () => setState(() {
                            mostrarConsultaBoleto = !mostrarConsultaBoleto;
                          }),
                        ),
                      ],
                    ),
                    if (mostrarConsultaBoleto) ...[
                      const SizedBox(height: 18),
                      _FormularioConsultaBoleto(
                        criterioBusqueda: criterioBusqueda,
                        controladorValorBusqueda: controladorValorBusqueda,
                        controladorPinConsulta: controladorPinConsulta,
                        pinConsultaVisible: pinConsultaVisible,
                        onCambiarCriterio: (valor) => setState(() {
                          criterioBusqueda = valor ?? 'Documento';
                          controladorValorBusqueda.clear();
                        }),
                        onAlternarPin: () => setState(() {
                          pinConsultaVisible = !pinConsultaVisible;
                        }),
                        onBuscar: _buscarBoleto,
                      ),
                    ],
                    if (snapshot.connectionState == ConnectionState.waiting)
                      const Padding(
                        padding: EdgeInsets.only(top: 18),
                        child: LinearProgressIndicator(),
                      ),
                    if (snapshot.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: Text(
                          'No se pudieron cargar los vuelos: ${snapshot.error}',
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _buscarBoleto() async {
    final valorBusqueda = controladorValorBusqueda.text.trim();
    final pinReserva = controladorPinConsulta.text.trim();
    final mensajeError = _validarConsulta(valorBusqueda, pinReserva);

    if (mensajeError != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(mensajeError)));
      return;
    }

    final reservaEncontrada = await context
        .read<RepositorioReservasLocal>()
        .buscarReservaConfirmadaParaBoleto(
          criterioBusqueda: criterioBusqueda,
          valorBusqueda: valorBusqueda,
          pinReserva: pinReserva,
        );

    if (!mounted) return;
    if (reservaEncontrada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se encontro una reserva confirmada con los datos ingresados.',
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PantallaBoletoReserva(reservaConfirmada: reservaEncontrada),
      ),
    );
  }

  String? _validarConsulta(String valorBusqueda, String pinReserva) {
    if (criterioBusqueda == 'Documento' && valorBusqueda.isEmpty) {
      return 'Ingresa el documento del pasajero.';
    }
    if (criterioBusqueda == 'Codigo de vuelo' &&
        !ExpresionesRegulares.codigoVuelo.hasMatch(
          valorBusqueda.toUpperCase(),
        )) {
      return 'Ingresa un codigo de vuelo valido, por ejemplo AF-GYE-UIO-001.';
    }
    if (criterioBusqueda == 'Codigo de reserva' &&
        !ExpresionesRegulares.codigoReserva.hasMatch(
          valorBusqueda.toUpperCase(),
        )) {
      return 'Ingresa un codigo de reserva valido, por ejemplo ALF-2026-4821.';
    }
    if (!ExpresionesRegulares.pinCuatroDigitos.hasMatch(pinReserva)) {
      return 'El PIN de reserva debe tener exactamente 4 digitos.';
    }
    return null;
  }
}

class _FormularioConsultaBoleto extends StatelessWidget {
  const _FormularioConsultaBoleto({
    required this.criterioBusqueda,
    required this.controladorValorBusqueda,
    required this.controladorPinConsulta,
    required this.pinConsultaVisible,
    required this.onCambiarCriterio,
    required this.onAlternarPin,
    required this.onBuscar,
  });

  final String criterioBusqueda;
  final TextEditingController controladorValorBusqueda;
  final TextEditingController controladorPinConsulta;
  final bool pinConsultaVisible;
  final ValueChanged<String?> onCambiarCriterio;
  final VoidCallback onAlternarPin;
  final VoidCallback onBuscar;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Consulta de boleto',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: criterioBusqueda,
              decoration: const InputDecoration(
                labelText: 'Criterio de busqueda',
              ),
              items: const [
                DropdownMenuItem(value: 'Documento', child: Text('Documento')),
                DropdownMenuItem(
                  value: 'Codigo de vuelo',
                  child: Text('Codigo de vuelo'),
                ),
                DropdownMenuItem(
                  value: 'Codigo de reserva',
                  child: Text('Codigo de reserva'),
                ),
              ],
              onChanged: onCambiarCriterio,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controladorValorBusqueda,
              decoration: InputDecoration(labelText: _etiquetaValorBusqueda),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controladorPinConsulta,
              decoration: InputDecoration(
                labelText: 'PIN de reserva',
                suffixIcon: IconButton(
                  icon: Icon(
                    pinConsultaVisible
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: onAlternarPin,
                ),
              ),
              obscureText: !pinConsultaVisible,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FormateadoresEntrada.pinReserva,
                LengthLimitingTextInputFormatter(4),
              ],
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              icon: const Icon(Icons.search),
              label: const Text('Buscar boleto'),
              onPressed: onBuscar,
            ),
          ],
        ),
      ),
    ).animate().fadeIn().slideY(begin: .05);
  }

  String get _etiquetaValorBusqueda {
    return switch (criterioBusqueda) {
      'Codigo de vuelo' => 'Ej: AF-GYE-UIO-001',
      'Codigo de reserva' => 'Ej: ALF-2026-4821',
      _ => 'Documento del pasajero',
    };
  }
}
