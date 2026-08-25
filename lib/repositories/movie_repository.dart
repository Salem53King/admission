import 'package:project1/data/movie_data.dart';
import 'package:project1/models/movie.dart';

class MovieRepository {
  final List<Movie> _movies = List<Movie>.from(movies);
  List<Movie> getMovies() {
    return List.unmodifiable(_movies);
  }
  void addMovie(Movie movie) {
    _movies.add(movie);
  }
  Movie? getMovieById(String id) {
    for (final movie in _movies) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}