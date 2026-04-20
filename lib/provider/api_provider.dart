import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/popular_movies.dart';

class ApiProvider {
  final String apiKey = 'f1a286e68c2d52221f5f624e7ff604de';
  final String baseUrl = 'https://api.themoviedb.org/3';

  Future<PopularMovies> getPopularMovies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/popular?api_key=$apiKey'),
    );

    if (response.statusCode == 200) {
      return PopularMovies.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load popular movies');
    }
  }
}
