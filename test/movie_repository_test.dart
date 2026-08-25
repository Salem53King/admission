import 'package:flutter_test/flutter_test.dart';
import 'package:project1/models/movie.dart';
import 'package:project1/repositories/movie_repository.dart';

void main() {
  test('Le repository ajoute un film', () {
    final repository = MovieRepository();

    final movie = Movie(
       id: 'test-1',
      title: 'Interstellar',
      rating: 4.8,
      imageUrl: 'assets/interstellar.jpg',
      year: 2014,
      genre: 'Science-fiction',
    );

    repository.addMovie(movie);

    final movies = repository.getMovies();

    expect(movies, contains(movie));
  });
    test('Le repository retourne les films', () {
      final repository = MovieRepository();

      final movies = repository.getMovies();

      expect(movies, isNotEmpty);
      expect(
        movies.any((movie) => movie.title == 'Avengers'),
        isTrue,
      );
    });
}