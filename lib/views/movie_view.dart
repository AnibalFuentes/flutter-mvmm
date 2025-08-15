import 'package:arch_mvmm/viewmodels/movie_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MovieView extends StatelessWidget {
  const MovieView({super.key});

  @override
  Widget build(BuildContext context) {
    final movieViewModel = Provider.of<MovieViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Movies List MVVM')),
      body:
          movieViewModel.isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: movieViewModel.movies.length,
                itemBuilder: (context, index) {
                  final movie = movieViewModel.movies[index];
                  return ListTile(
                    title: Text("${movie.title} (${movie.year})"),
                    subtitle: Text("${movie.director}, ${movie.gender}"),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          movieViewModel.fetchMovies();
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
