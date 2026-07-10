class Movie {
  final int id;
  final String title;
  final String poster;
  final String releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.poster,
    required this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      poster: json['posterURL'] ?? '',
      releaseDate: json['releaseDate'] ?? '',
    );
  }
}
