class MovieDetail {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final String releaseDate;
  final int runtime;
  final List<String> genres;
  final double voteAverage;

  MovieDetail({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    required this.overview,
    required this.releaseDate,
    required this.runtime,
    required this.genres,
    required this.voteAverage,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    var genList = json['genres'] as List? ?? [];
    List<String> genreNames = genList.map((g) => g['name'] as String).toList();

    return MovieDetail(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      overview: json['overview'] ?? '',
      releaseDate: json['release_date'] ?? '',
      runtime: json['runtime'] ?? 0,
      genres: genreNames,
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
    );
  }
}
