import 'dart:convert';
import 'package:http/http.dart' as http;

class MovieApi {
  final String baseUrl = 'https://swapi.info/api';

  Future<List<Map<String, dynamic>>> getMovies() async {
    final url = Uri.parse('$baseUrl/films');
    
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final dynamic jsonData = json.decode(response.body);
        
        if (jsonData is List) {
          return jsonData.cast<Map<String, dynamic>>();
        } else if (jsonData is Map && jsonData.containsKey('results')) {
          final List<dynamic> results = jsonData['results'] ?? [];
          return results.cast<Map<String, dynamic>>();
        } else {
          throw Exception('Format de réponse API inattendu');
        }
      } else {
        throw Exception('Erreur HTTP: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de chargement des films: $e');
    }
  }

  Future<Map<String, dynamic>> getMovieById(int id) async {
    final url = Uri.parse('$baseUrl/films/$id');
    
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final dynamic jsonData = json.decode(response.body);
        
        if (jsonData is Map<String, dynamic>) {
          return jsonData;
        } else {
          throw Exception('Format de réponse API inattendu');
        }
      } else {
        throw Exception('Erreur HTTP: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur lors du chargement du film: $e');
    }
  }
}