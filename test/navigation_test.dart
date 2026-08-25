import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project1/repositories/movie_repository.dart';
import 'package:project1/router.dart';
import 'package:project1/widgets/movie_card.dart';

void main() {
  Widget buildApp(MovieRepository repository) {
    final router = createRouter(
      repository,
      onToggleTheme: () {},
      isDarkMode: () => false,
      onThemeChanged: (_) {},
    );

    return MaterialApp.router(routerConfig: router);
  }

  testWidgets(
    'navigue de l\'accueil vers le détail en passant l\'id du film sélectionné',
    (WidgetTester tester) async {
      final repository = MovieRepository();
      await tester.pumpWidget(buildApp(repository));
      await tester.pumpAndSettle();

      expect(find.text('Films'), findsOneWidget);

      await tester.tap(find.byType(MovieCard).first);
      await tester.pumpAndSettle();

      expect(find.text('Détail du film'), findsOneWidget);
      final expectedTitle = repository.getMovies().first.title;
      expect(find.text(expectedTitle), findsOneWidget);
    },
  );

  testWidgets(
    'affiche "Film introuvable" pour un id de film inexistant',
    (WidgetTester tester) async {
      final repository = MovieRepository();
      final router = createRouter(
        repository,
        onToggleTheme: () {},
        isDarkMode: () => false,
        onThemeChanged: (_) {},
      );

      router.go('/movies/id-qui-n-existe-pas');

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      expect(find.text('Film introuvable'), findsOneWidget);
    },
  );

  testWidgets(
    'navigue vers l\'écran des paramètres via l\'icône dédiée',
    (WidgetTester tester) async {
      final repository = MovieRepository();
      await tester.pumpWidget(buildApp(repository));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.settings));
      await tester.pumpAndSettle();

      expect(find.text('Paramètres'), findsOneWidget);
      expect(find.text('Mode sombre'), findsOneWidget);
    },
  );

  testWidgets(
    'navigue vers le formulaire d\'ajout et revient à l\'accueil avec le nouveau film dans la liste',
    (WidgetTester tester) async {
      final repository = MovieRepository();
      final initialCount = repository.getMovies().length;

      await tester.pumpWidget(buildApp(repository));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('Ajouter un film'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Titre'),
        'Nouveau Film',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Note'),
        '4.0',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Année'),
        '2023',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Genre'),
        'Drame',
      );
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('titanic.jpg').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ajouter'));
      await tester.pumpAndSettle();

      // Retour sur l'accueil, avec le film ajouté dans le repository.
      expect(find.text('Films'), findsOneWidget);
      expect(repository.getMovies().length, initialCount + 1);
      expect(
        repository.getMovies().any((m) => m.title == 'Nouveau Film'),
        isTrue,
      );
    },
  );
}