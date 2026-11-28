class Gasto {
  final String descripcion;
  final double valor;
  final String categoria;
  final DateTime fecha;

  Gasto({
    required this.descripcion,
    required this.valor,
    required this.categoria,
    required this.fecha,
  });

  Map<String, dynamic> toJson() {
    return {
      'descripcion': descripcion,
      'valor': valor,
      'categoria': categoria,
      'fecha': fecha.toIso8601String(),
    };
  }

  factory Gasto.fromJson(Map<String, dynamic> json) {
    return Gasto(
      descripcion: json['descripcion'] as String,
      valor: (json['valor'] as num).toDouble(),
      categoria: json['categoria'] as String,
      fecha: DateTime.parse(json['fecha'] as String),
    );
  }
}
