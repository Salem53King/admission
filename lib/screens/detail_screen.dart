import 'package:flutter/material.dart';
import 'package:project1/models/movie.dart';
import 'package:project1/widgets/movie_rating.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie;

  const DetailScreen({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail du film'),
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  movie.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 12),
                Text(
                  movie.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(movie.genre),
                const SizedBox(height: 8),
                MovieRating(
                  rating: movie.rating,
                ),
                const SizedBox(height: 8),
                Text('${movie.year}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}