class ExpresionesRegulares {
  static final email = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');
  static final cedula = RegExp(r'^\d{10}$');
  static final pasaporte = RegExp(r'^[A-Za-z0-9]{6,12}$');
  static final ruc = RegExp(r'^\d{13}$');
  static final codigoVuelo = RegExp(r'^AF-[A-Z]{3}-[A-Z]{3}-\d{3}$');
  static final codigoReserva = RegExp(r'^ALF-\d{4}-\d{4}$');
  static final pinCuatroDigitos = RegExp(r'^\d{4}$');
}
