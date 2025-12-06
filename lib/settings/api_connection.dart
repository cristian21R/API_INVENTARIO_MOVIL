import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiConnection {
  static final ApiConnection instance = ApiConnection.internal();
  factory ApiConnection() => instance;
  ApiConnection.internal();
  final String baseUrl = "http://127.0.0.1:8000/api/";

  //funcion para metodo GET
  Future<List<dynamic>> get(String servicio) async {
    //http://127.0.0.1:8000/api/autores
    final response = await http.get(Uri.parse("$baseUrl$servicio"));
    if (response.statusCode != 200) {
      throw Exception("Error en la consulta ${response.body}");
    }
    // endcode de json a
    // decode a un string de un json
    return jsonDecode(response.body);
  }

  //funcion para metodo POST
  Future<List<dynamic>> post(String servicio, Map<String, dynamic> data) async {
    //http://127.0.0.1:8000/api/autores
    final response = await http.post(
      Uri.parse("$baseUrl$servicio"),
      body: jsonEncode(data),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Error en la consulta ${response.body}");
    }
    // endcode de json a
    // decode a un string de un json
    return jsonDecode(response.body);
  }

  //funcion para metodo PATCH  or PUT
  Future<List<dynamic>> patch(
    String servicio,
    Map<String, dynamic> data,
  ) async {
    //http://127.0.0.1:8000/api/autores
    final response = await http.patch(
      Uri.parse("$baseUrl$servicio"),
      body: jsonEncode(data),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Error en la consulta ${response.body}");
    }
    // endcode de json a
    // decode a un string de un json
    return jsonDecode(response.body);
  }

  //funcion para metodo DELETE
  Future<List<dynamic>> delete(String servicio) async {
    //http://127.0.0.1:8000/api/autores
    final response = await http.delete(Uri.parse("$baseUrl$servicio"));
    if (response.statusCode != 200) {
      throw Exception("Error en la consulta ${response.body}");
    }
    // endcode de json a
    // decode a un string de un json
    return jsonDecode(response.body);
  }
}
