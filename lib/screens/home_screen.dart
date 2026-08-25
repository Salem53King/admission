import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/models/movie.dart';
import 'package:project1/repositories/movie_repository.dart';
import 'package:project1/widgets/movie_card.dart';
import 'package:project1/widgets/movie_search_bar.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
   final MovieRepository repository;
  const HomeScreen({
    super.key,
    required this.onToggleTheme,
    required this.repository,
    });
  @override
  State<HomeScreen> createState() => _HomeScreenState();
  }

class _HomeScreenState extends State<HomeScreen>{
  String searchQuery = '';
  @override
   Widget build(BuildContext context) {
       final repository = widget.repository;
      final List <Movie> filteredMovies =  repository.getMovies().where((movie){
          return movie.title.toLowerCase().contains(
            searchQuery.trim().toLowerCase(),
          ) ;
      }).toList();
    return Scaffold(
  appBar: AppBar(
    title: const Text('Films'),
    actions: [
      IconButton(
        onPressed: () async {
          final movie = await context.push<Movie> ('/add');
          if(movie != null) {
            setState(() {
              repository.addMovie(movie);
            });
          }
        }, 
        icon: const Icon(Icons.add),
      ),
      IconButton(
        onPressed: widget.onToggleTheme,
        icon: const Icon(Icons.dark_mode),
      ),
       IconButton(
        onPressed: () {
          context.push('/settings');
        },
        icon: const Icon(Icons.settings),
  ),
    ]
  ),
  
  body: Column(
    children: [
        MovieSearchBar(
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          }
          ),
    const Text('Films populaires'),
      Expanded(
  child: LayoutBuilder(
    builder: (context, constraints) {
      int columns;
      if (constraints.maxWidth < 600) {
        columns = 2;
      } else if (constraints.maxWidth < 900) {
        columns = 3;
      } else {
        columns = 4;
      }
      return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          childAspectRatio: 0.5,
        ),
        itemCount: filteredMovies.length,
        itemBuilder: (context, index) {
          return MovieCard(
            movie: filteredMovies[index],
            onTap: () {
              context.push(
                '/movies/${filteredMovies[index].id}',
              );
            },
          );
        },
      );
    },
  ),
),
      
    ]
   ),
   );
  }
  
}