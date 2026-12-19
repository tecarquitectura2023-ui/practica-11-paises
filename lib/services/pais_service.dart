
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pais.dart';

class PaisService {
  // Dirección de la API indicada en la práctica.
  static const String url =
      'https://api.restcountries.com/countries/v5';

  // La clave será proporcionada cuando esté disponible.
  final String apiKey;

  PaisService({required this.apiKey});

  // Obtener los primeros 25 países.
  Future<List<Pais>> obtenerPaises() async {
    final uri = Uri.parse('$url?limit=25');

    final respuesta = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Accept': 'application/json',
      },
    );

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      final lista = datos['data']['objects'] as List;

      return lista.map((item) {
        return Pais.fromJson(item);
      }).toList();
    } else {
      throw Exception(
        'Error del servidor: ${respuesta.statusCode}',
      );
    }
  }

  // Buscar un país por su nombre.
  Future<List<Pais>> buscarPais(String nombre) async {
    final uri = Uri.parse(
      '$url?q=${Uri.encodeQueryComponent(nombre)}',
    );

    final respuesta = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Accept': 'application/json',
      },
    );

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      final lista = datos['data']['objects'] as List;

      return lista.map((item) {
        return Pais.fromJson(item);
      }).toList();
    } else {
      throw Exception(
        'Error al buscar el país: ${respuesta.statusCode}',
      );
    }
  }

}
