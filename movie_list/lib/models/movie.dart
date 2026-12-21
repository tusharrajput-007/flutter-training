class Movie {
  Movie({required this.id, required this.title, required this.posterUrl});

  final String id;
  final String title;
  final String? posterUrl;

  factory Movie.fromJson(Map<String, dynamic> json) {
    String? poster = json['poster_path'];

    if (poster != null && poster.isNotEmpty) {
      poster = poster.replaceFirst('/original/', '/w342/');
    } else {
      poster = null;
    }

    return Movie(
      id: json['id'].toString(),
      title: json['original_title'] ?? 'Unknown title',
      posterUrl: poster,
    );
  }
}
