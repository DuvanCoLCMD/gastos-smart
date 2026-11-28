import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/tasa_cambio.dart';

class MonedaService {
  Future<TasaCambio> obtenerTasas() async {
    final url = Uri.parse('https://open.er-api.com/v6/latest/COP');

    final respuesta = await http.get(url).timeout(const Duration(seconds: 15));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;

      if (datos['result'] != 'success') {
        throw Exception('Error en la respuesta de la API');
      }

      return TasaCambio.fromJson(datos);
    } else {
      throw Exception('No se pudieron obtener las tasas');
    }
  }
}
