import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/dato_modelo.dart';

class ApiService {
  // URL de la API asignada 
  final String _baseUrl = "https://jsonplaceholder.typicode.com/todos";

  Future<List<DatoModelo>> obtenerTareas() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> datosJson = jsonDecode(response.body);
        // Transformar la lista JSON a nuestra lista de objetos local 
        return datosJson.map((t) => DatoModelo.fromJson(t)).toList();
      } else {
        throw Exception('Error de conexión: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Fallo en la prueba de conectividad: $e');
    }
  }
}