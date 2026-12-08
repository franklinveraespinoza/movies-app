import 'package:flutter/material.dart';
import 'movie_model.dart';
import 'movie_card.dart';

class MovieList extends StatelessWidget {
  final List<Movie> movies;

  const MovieList(this.movies, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(context) {
    return ListView.builder(
      itemCount: movies.length,
      // ignore: avoid_types_as_parameter_names
      itemBuilder: (context, int) {
        return MovieCard(movies[int]);
      },
    );
  }
}
