import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/screens/add_movie_screen.dart';

void main() {
  // On enveloppe AddMovieScreen dans un mini GoRouter avec une page
  // d'accueil, car le formulaire utilise context.pop() (extension go_router)
  // pour renvoyer le film créé à l'écran précédent.
  GoRouter buildRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => context.push('/add'),
                child: const Text('Ouvrir le formulaire'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/add',
          builder: (context, state) => const AddMovieScreen(),
        ),
      ],
    );
  }

  Future<void> openForm(WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: buildRouter()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ouvrir le formulaire'));
    await tester.pumpAndSettle();
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.text('Ajouter'));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'affiche un message d\'erreur par champ quand le formulaire est vide',
    (WidgetTester tester) async {
      await openForm(tester);
      await submit(tester);

      expect(find.text('Le titre est obligatoire'), findsOneWidget);
      expect(find.text('La note est obligatoire'), findsOneWidget);
      expect(find.text('L\' année est obligatoire'), findsOneWidget);
      expect(find.text('Le genre est obligatoire'), findsOneWidget);
      expect(find.text('Veuillez sélectionner une image'), findsOneWidget);

      // La validation a échoué : le formulaire reste affiché, pas de pop.
      expect(find.byType(AddMovieScreen), findsOneWidget);
    },
  );

  testWidgets(
    'rejette une note non numérique et une note hors de l\'intervalle 0-5',
    (WidgetTester tester) async {
      await openForm(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Note'),
        'abc',
      );
      await submit(tester);
      expect(find.text('La note doit être un nombre'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Note'),
        '9.5',
      );
      await submit(tester);
      expect(
        find.text('La note doit être comprise en 0 et 5'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'rejette une année non numérique et une année antérieure à 1900',
    (WidgetTester tester) async {
      await openForm(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Année'),
        'abcd',
      );
      await submit(tester);
      expect(find.text('L\' année doit être un entier'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Année'),
        '1850',
      );
      await submit(tester);
      expect(
        find.text('L\' année doit être supérieure ou égale à 1900'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'ferme le formulaire et renvoie le film créé quand tous les champs sont valides',
    (WidgetTester tester) async {
      await openForm(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Titre'),
        'Dune',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Note'),
        '4.2',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Année'),
        '2021',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Genre'),
        'Science-fiction',
      );

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('avengers.jpg').last);
      await tester.pumpAndSettle();

      await submit(tester);

      // Le formulaire valide s'est fermé : on est revenu sur l'écran d'accueil.
      expect(find.byType(AddMovieScreen), findsNothing);
      expect(find.text('Ouvrir le formulaire'), findsOneWidget);
    },
  );
}