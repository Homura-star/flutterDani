import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/anime.dart';

class AnimeApiProvider {
  final String baseUrl = 'https://api.jikan.moe/v4';

  Future<AnimeResponse> getPopularAnime() async {
    final response = await http.get(Uri.parse('$baseUrl/top/anime'));
    if (response.statusCode == 200) {
      return AnimeResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal memuat popular anime');
    }
  }

  Future<AnimeResponse> searchAnime(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/anime?q=$query&sfw=true'));
    if (response.statusCode == 200) {
      return AnimeResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal mencari anime');
    }
  }
}
