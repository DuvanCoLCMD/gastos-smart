class TasaCambio {
  final String monedaBase;
  final Map<String, double> tasas;

  TasaCambio({required this.monedaBase, required this.tasas});

  factory TasaCambio.fromJson(Map<String, dynamic> json) {
    final datos = json['rates'] as Map<String, dynamic>;

    return TasaCambio(
      monedaBase: json['base_code'] as String,
      tasas: datos.map(
        (clave, valor) => MapEntry(clave, (valor as num).toDouble()),
      ),
    );
  }
}
