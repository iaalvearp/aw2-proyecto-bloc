import 'package:flutter/services.dart';

class FormateadoresEntrada {
  static final telefono = FormateadorTelefonoInternacional();
  static final valorMonetario = FilteringTextInputFormatter.allow(
    RegExp(r'^\d+\.?\d{0,2}'),
  );
  static final pinReserva = FilteringTextInputFormatter.digitsOnly;
  static final soloDigitos = FilteringTextInputFormatter.digitsOnly;
  static final pasaporte = FilteringTextInputFormatter.allow(
    RegExp(r'[A-Za-z0-9]'),
  );
}

class FormateadorTelefonoInternacional extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitos = newValue.text.replaceAll(RegExp(r'\D'), '');
    final digitosLimitados = digitos.length > 9
        ? digitos.substring(0, 9)
        : digitos;
    final textoFormateado = _formatearNumeroNacional(digitosLimitados);

    return TextEditingValue(
      text: textoFormateado,
      selection: TextSelection.collapsed(offset: textoFormateado.length),
    );
  }

  String _formatearNumeroNacional(String digitos) {
    if (digitos.length <= 2) return digitos;
    if (digitos.length <= 5) {
      return '${digitos.substring(0, 2)} ${digitos.substring(2)}';
    }
    return '${digitos.substring(0, 2)} ${digitos.substring(2, 5)} ${digitos.substring(5)}';
  }
}
