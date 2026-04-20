class AnimeResponse {
  late List<Anime> data;

  AnimeResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Anime>[];
      json['data'].forEach((v) {
        data.add(Anime.fromJson(v));
      });
    } else {
      data = [];
    }
  }
}

class Anime {
  late int malId;
  late String title;
  late String imageUrl;
  late String overview;
  late String releaseYear;
  late double score;

  Anime.fromJson(Map<String, dynamic> json) {
    malId = json['mal_id'] ?? 0;
    title = json['title'] ?? 'Unknown';
    
    // Mengekstrak image cover dari response nested
    try {
      String rawUrl = json['images']['jpg']['large_image_url'] ?? 
                 json['images']['jpg']['image_url'] ?? 
                 json['images']['webp']['image_url'] ?? '';
      
      if (rawUrl.isNotEmpty) {
        // Menggunakan proxy gambar (wsrv.nl) untuk mem-bypass error CORS pada Flutter Web
        imageUrl = "https://wsrv.nl/?url=$rawUrl";
      } else {
        imageUrl = '';
      }
    } catch(e) {
      imageUrl = '';
      print("Error parsing image: $e");
    }
    
    overview = json['synopsis'] ?? 'Sinopsis tidak tersedia';
    releaseYear = (json['year'] ?? json['aired']['string'] ?? 'Tanggal tidak diketahui').toString();
    score = (json['score'] ?? 0.0).toDouble();
  }
}
