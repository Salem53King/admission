import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project1/repositories/movie_repository.dart';
import 'package:project1/screens/home_screen.dart';

void main() {
  testWidgets(
    'La recherche affiche le film correspondant',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: HomeScreen(
            repository: MovieRepository(),
            onToggleTheme: () {},
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);
      await tester.enterText(
        find.byType(TextField),
        'Titanic',
      );
      await tester.pumpAndSettle();

      expect(find.text('Titanic'), findsWidgets);
    },
  );
}