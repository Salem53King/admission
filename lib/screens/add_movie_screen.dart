import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/data/movie_images.dart';
import 'package:project1/models/movie.dart';



class AddMovieScreen extends StatefulWidget {
  const AddMovieScreen({super.key});

  @override
  State<AddMovieScreen> createState() => _AddMovieScreenState();
}

class _AddMovieScreenState extends State<AddMovieScreen> {

  final  _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final ratingController = TextEditingController();
  final yearController = TextEditingController();
  final genreController = TextEditingController();

  String? selectedImage;

    @override
    void dispose() {
      titleController.dispose();
      ratingController.dispose();
      yearController.dispose();
      genreController.dispose();
      
        super.dispose();
    }
        @override
      Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
      title: const Text('Ajouter un film'),
     ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Titre',
                    hintText: 'Ex: Avengers',
                    border: OutlineInputBorder(),
                  ),
                  validator:(value) {
                    if(value == null || value.isEmpty) {
                      return 'Le titre est obligatoire';
                    }
                    return null;
                  },
                  ),
                  const SizedBox(height: 16),
                TextFormField(
                  controller: ratingController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Note',
                    hintText: 'E.x: 4.5',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                     if(value == null || value.isEmpty) {
                      return 'La note est obligatoire';
                     }
                        final rating = double.tryParse(value);
                    if(rating == null) {
                        return 'La note doit être un nombre';
                    }
                     if(rating < 0 || rating > 5) {
                        return 'La note doit être comprise en 0 et 5';
                    }
                    return null;
                  }
                ),
                  const SizedBox(height: 16),
                TextFormField(
                   controller: yearController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Année',
                    hintText: 'E.x: 2025',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                     if(value == null || value.isEmpty) {
                      return 'L\' année est obligatoire';
                     }
                        final year = int.tryParse(value);
                    if(year == null) {
                        return 'L\' année doit être un entier';
                    }
                     if(year < 1900) {
                        return 'L\' année doit être supérieure ou égale à 1900';
                    }
                    return null;
                  }
                ),
               const SizedBox(height: 16),
                TextFormField(
                   controller: genreController,
                   decoration: const InputDecoration(
                    labelText: 'Genre',
                    hintText: 'E.x: Action',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty) {
                      return 'Le genre est obligatoire';
                     }
                    return null;
                  },
                ),
               const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                      initialValue: selectedImage,
                      decoration: const InputDecoration(
                        labelText: 'Image',
                        border: OutlineInputBorder(),
                      ),
                      hint: const Text('Sélectionner une image'),
                      items: movieImages.map((image) {
                        return DropdownMenuItem<String>(
                          value: image,
                          child: Text(image.split('/').last),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedImage = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez sélectionner une image';
                        }
                        return null;
                      },
                    ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: (){
                    if(_formKey.currentState!.validate()) {
                      final movie = Movie (
                         id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: titleController.text,
                        rating: double.parse(ratingController.text),
                        imageUrl: selectedImage!,
                        year: int.parse(yearController.text),
                        genre: genreController.text,
                      );
                      context.pop(movie);
                    }
                  }, 
                  child: const Text('Ajouter')
                ),
              ],
          ),
          ),
      ),
    );
  }

}
