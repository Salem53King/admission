import 'package:flutter_test/flutter_test.dart';
import 'package:project1/models/movie.dart';

void main() {
  test('Un film est correctement créé', () {
    final movie = Movie(
      id: '1',
      title: 'Avengers',
      rating: 4.5,
      imageUrl: 'assets/avengers.jpg',
      year: 2012,
      genre: 'Action',
    );

    expect(movie.title, 'Avengers');
    expect(movie.rating, 4.5);
    expect(movie.imageUrl, 'assets/avengers.jpg');
    expect(movie.year, 2012);
    expect(movie.genre, 'Action');
  });
  test('Un film peut avoir une autre note', () {
    final movie = Movie(
       id: '6',
      title: 'Titanic',
      rating: 3.5,
      imageUrl: 'assets/titanic.jpg',
      year: 1997,
      genre: 'Romance',
    );

    expect(movie.rating, 3.5);
  });
}