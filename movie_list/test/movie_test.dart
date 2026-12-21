import 'package:flutter_test/flutter_test.dart';
import 'package:movie_list/models/movie.dart';

void main() {
  test('poster is switched to the small size', () {
    final movie = Movie.fromJson({
      'id': 'abc',
      'original_title': 'Moana',
      'poster_path': 'https://image.tmdb.org/t/p/original/x.jpg',
    });
    expect(movie.title, 'Moana');
    expect(movie.posterUrl, 'https://image.tmdb.org/t/p/w342/x.jpg');
  });

  test('missing or empty poster gives null (placeholder is shown)', () {
    expect(Movie.fromJson({'id': 1, 'original_title': 'A', 'poster_path': null}).posterUrl, isNull);
    expect(Movie.fromJson({'id': 2, 'original_title': 'B', 'poster_path': ''}).posterUrl, isNull);
    expect(Movie.fromJson({'id': 3, 'original_title': 'C'}).posterUrl, isNull);
  });
}
