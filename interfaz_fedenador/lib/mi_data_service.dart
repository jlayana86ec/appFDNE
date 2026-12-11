
import 'dart:convert';

import 'package:http/http.dart' as http;

class MiDataService {
  static const String apiUrl =
      'https://fedenador.org.ec/wp-json/fedenador/v1/mi-data';

  static Future<Map<String, dynamic>> obtenerMiData() async {
    final respuesta = await http
        .get(Uri.parse(apiUrl))
        .timeout(const Duration(seconds: 15));

    if (respuesta.statusCode != 200) {
      throw Exception(
        'Error al consultar MI DATA: ${respuesta.statusCode}',
      );
    }

    final datos = jsonDecode(utf8.decode(respuesta.bodyBytes));

    if (datos is! Map<String, dynamic>) {
      throw const FormatException(
        'La respuesta de MI DATA no tiene el formato esperado.',
      );
    }

    return datos;
  }
}
