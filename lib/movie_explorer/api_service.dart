import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/movie.dart';

class ApiService {
  final String apiKey = '66724b43fd65626d094c48b4e646d3c3';
  final String baseUrl = 'https://api.themoviedb.org/3';

  Future<List<Movie>> getPopularMovies() async {
    final response = await http.get(Uri.parse('$baseUrl/movie/popular?api_key=$apiKey'));
    
    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      final List results = decodedData['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load popular movies');
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/search/movie?query=$query&api_key=$apiKey'));
    
    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      final List results = decodedData['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Failed to search movies');
    }
  }
}
