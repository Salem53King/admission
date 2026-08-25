import 'package:flutter/material.dart';

class MovieSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const MovieSearchBar({
    super.key,
    required this.onChanged,
    });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: const InputDecoration(
        labelText: 'Rechercher un film',
        hintText: 'Ex: Avengers',
        prefixIcon: Icon(Icons.search),
        border:OutlineInputBorder(),
      ),
    );
  }
}