import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:project1/repositories/movie_repository.dart';
import 'package:project1/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final MovieRepository repository = MovieRepository();

  bool isDarkMode = false;

  late final GoRouter appRouter;

  @override
  void initState() {
    super.initState();

    appRouter = createRouter(
      repository,
      onToggleTheme: toggleTheme,
      isDarkMode: () => isDarkMode,
      onThemeChanged: changeTheme,
    );
  }

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  void changeTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Movies App',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),

      darkTheme: ThemeData.dark(),

      themeMode: isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      routerConfig: appRouter,
    );
  }
}