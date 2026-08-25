import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:project1/repositories/movie_repository.dart';
import 'package:project1/screens/add_movie_screen.dart';
import 'package:project1/screens/detail_screen.dart';
import 'package:project1/screens/home_screen.dart';
import 'package:project1/screens/settings_screen.dart';

GoRouter createRouter(
  MovieRepository repository, {
  required VoidCallback onToggleTheme,
  required bool Function() isDarkMode,
  required ValueChanged<bool> onThemeChanged,
}) {
  return GoRouter(
    initialLocation: '/',

    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return HomeScreen(
            repository: repository,
            onToggleTheme: onToggleTheme,
          );
        },
      ),

      GoRoute(
        path: '/movies/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final movie = repository.getMovieById(id);

          if (movie == null) {
            return const Scaffold(
              body: Center(
                child: Text('Film introuvable'),
              ),
            );
          }

          return DetailScreen(
            movie: movie,
          );
        },
      ),

      GoRoute(
        path: '/add',
        builder: (context, state) {
          return const AddMovieScreen();
        },
      ),

      GoRoute(
        path: '/settings',
        builder: (context, state) {
          return SettingsScreen(
            isDarkMode: isDarkMode(),
            onThemeChanged: onThemeChanged,
          );
        },
      ),
    ],
  );
}