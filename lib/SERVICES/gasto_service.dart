import 'dart:io';
import 'dart:convert';

import 'package:path_provider/path_provider.dart';

import '../models/gasto.dart';

class GastoService {
  Future<File> _obtenerArchivo() async {
    final directorio = await getApplicationDocumentsDirectory();

    return File('${directorio.path}/gastos.json');
  }

  Future<void> guardarGastos(List<Gasto> gastos) async {
    final archivo = await _obtenerArchivo();

    final datos = gastos.map((gasto) {
      return gasto.toJson();
    }).toList();

    await archivo.writeAsString(jsonEncode(datos));
  }

  Future<List<Gasto>> cargarGastos() async {
    final archivo = await _obtenerArchivo();

    if (!await archivo.exists()) {
      return [];
    }

    final contenido = await archivo.readAsString();

    final List<dynamic> datos = jsonDecode(contenido);

    return datos.map((dato) {
      return Gasto.fromJson(dato as Map<String, dynamic>);
    }).toList();
  }
}
