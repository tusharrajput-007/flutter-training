import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_list/constants.dart';
import 'package:movie_list/models/movie.dart';

class MovieApi {
  Future<List<Movie>> getMovies() async {
    http.Response response = await http.get(Uri.parse(kMoviesUrl));

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    Map<String, dynamic> body = jsonDecode(response.body);
    List<dynamic> movieList = body['data'];

    List<Movie> movies = [];
    for (var movieJson in movieList) {
      movies.add(Movie.fromJson(movieJson));
    }
    return movies;
  }
}