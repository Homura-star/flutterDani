import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/popular_movies.dart';

class ApiProvider {
  String apiKey = 'YOUR_API_KEY_HERE'; // Ganti dengan API key Anda
  String baseUrl = 'https://api.themoviedb.org/3';

  Future<PopularMovies> getPopularMovies() async {
    var url = Uri.parse('$baseUrl/movie/popular?api_key=$apiKey');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      return PopularMovies.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load popular movies');
    }
  }
}
