class PopularMovies {
  late int page;
  late List<Results> results;

  PopularMovies.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results.add(Results.fromJson(v));
      });
    }
  }
}

class Results {
  late String title;
  late String posterPath;
  late String overview;
  late String releaseDate;

  Results.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    posterPath = json['poster_path'];
    overview = json['overview'];
    releaseDate = json['release_date'];
  }
}
