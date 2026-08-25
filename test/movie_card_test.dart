import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project1/models/movie.dart';
import 'package:project1/widgets/movie_card.dart';
import 'package:project1/widgets/movie_rating.dart';

void main() {
  final testMovie = Movie(
    id: '1',
    title: 'Interstellar',
    rating: 4.8,
    imageUrl: 'assets/images/avengers.jpg',
    year: 2014,
    genre: 'Science-fiction',
  );

  Future<void> pumpMovieCard(
    WidgetTester tester, {
    required VoidCallback onTap,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MovieCard(
            movie: testMovie,
            onTap: onTap,
          ),
        ),
      ),
    );
  }

  testWidgets('affiche le titre, le genre et la note du film reçu en paramètre',
      (WidgetTester tester) async {
    await pumpMovieCard(tester, onTap: () {});
    await tester.pumpAndSettle();

    expect(find.text('Interstellar'), findsOneWidget);
    expect(find.text('Science-fiction'), findsOneWidget);
    expect(find.byType(MovieRating), findsOneWidget);

    final rating = tester.widget<MovieRating>(find.byType(MovieRating));
    expect(rating.rating, 4.8);
  });

  testWidgets('affiche l\'image correspondant à movie.imageUrl',
      (WidgetTester tester) async {
    await pumpMovieCard(tester, onTap: () {});
    await tester.pumpAndSettle();

    final image = tester.widget<Image>(find.byType(Image));
    final provider = image.image as AssetImage;
    expect(provider.assetName, testMovie.imageUrl);
  });

  testWidgets('déclenche le callback onTap quand la carte est pressée',
      (WidgetTester tester) async {
    var tapped = false;

    await pumpMovieCard(
      tester,
      onTap: () {
        tapped = true;
      },
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();

    expect(tapped, isTrue);
  });

  testWidgets('affiche un titre différent pour un autre film passé en paramètre',
      (WidgetTester tester) async {
    final otherMovie = Movie(
      id: '2',
      title: 'Titanic',
      rating: 3.5,
      imageUrl: 'assets/images/titanic.jpg',
      year: 1997,
      genre: 'Romance',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MovieCard(
            movie: otherMovie,
            onTap: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Titanic'), findsOneWidget);
    expect(find.text('Interstellar'), findsNothing);
  });
}