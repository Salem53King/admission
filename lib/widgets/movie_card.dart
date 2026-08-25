import 'package:flutter/material.dart';
import 'package:project1/models/movie.dart';
import 'package:project1/widgets/movie_rating.dart';


class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieCard({
    super.key,
    required this.movie,
    required this.onTap,
    });
  @override
  Widget build(BuildContext context) {
    return  InkWell(
  onTap: onTap,
  child: Card(
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Image.asset(
          movie.imageUrl,
          height: 140,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
          const SizedBox(height: 8),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(movie.genre),
          MovieRating(
            rating: movie.rating,
          ),
        ],
      ),
    ),
  ),
);
    
  }
}