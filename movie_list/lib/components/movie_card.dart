import 'package:material_ui/material_ui.dart';
import 'package:movie_list/constants.dart';
import 'package:movie_list/models/movie.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    super.key,
    required this.movie,
    required this.isWatched,
    required this.onWatchTrailer,
  });

  final Movie movie;
  final bool isWatched;
  final void Function() onWatchTrailer;

  Widget buildPlaceholder() {
    return Container(
      width: kPosterWidth,
      height: kPosterHeight,
      color: kPlaceholderColour,
      child: const Icon(Icons.movie, size: 40.0, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            movie.posterUrl == null
                ? buildPlaceholder()
                : Image.network(
                    movie.posterUrl!,
                    width: kPosterWidth,
                    height: kPosterHeight,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => buildPlaceholder(),
                  ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: kMovieTitleTextStyle),
                  const SizedBox(height: 12.0),
                  ElevatedButton(
                    onPressed: isWatched ? null : onWatchTrailer,
                    child: Text(isWatched ? 'Trailer watched' : 'Watch trailer'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
