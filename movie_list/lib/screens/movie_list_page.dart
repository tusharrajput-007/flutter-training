import 'package:material_ui/material_ui.dart';
import 'package:movie_list/constants.dart';
import 'package:movie_list/components/movie_card.dart';
import 'package:movie_list/models/movie.dart';
import 'package:movie_list/services/movie_api.dart';
import 'package:movie_list/services/watched_storage.dart';

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  final movieApi = MovieApi();
  final watchedStorage = WatchedStorage();

  List<Movie> movies = [];
  List<String> watchedIds = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadMovies();
  }

  void loadMovies() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      List<Movie> loadedMovies = await movieApi.getMovies();
      List<String> loadedWatchedIds = await watchedStorage.getWatchedIds();
      setState(() {
        movies = loadedMovies;
        watchedIds = loadedWatchedIds;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Could not load movies. Check your internet connection.';
        isLoading = false;
      });
    }
  }

  void markAsWatched(Movie movie) {
    setState(() {
      watchedIds.add(movie.id);
    });
    watchedStorage.saveWatchedIds(watchedIds);
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(errorMessage!, style: kErrorTextStyle, textAlign: TextAlign.center),
            const SizedBox(height: 12.0),
            ElevatedButton(onPressed: loadMovies, child: const Text('Try again')),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context, index) {
        Movie movie = movies[index];
        return MovieCard(
          movie: movie,
          isWatched: watchedIds.contains(movie.id),
          onWatchTrailer: () {
            markAsWatched(movie);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
      ),
      body: buildBody(),
    );
  }
}
