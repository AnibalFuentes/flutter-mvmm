import 'package:arch_mvmm/models/movies_model.dart';

class MovieService {

  Future<List<Movie>> fetchMovies() async {
    await Future.delayed(const Duration(seconds: 3));

    return [
      Movie(
        title: 'Inception',
        director: 'Christopher Nolan',
        gender: 'Science Fiction',
        year: 2010,
      ),
      Movie(
        title: 'The Godfather',
        director: 'Francis Ford Coppola',
        gender: 'Crime',
        year: 1972,
      ),
      Movie(
        title: 'Pulp Fiction',
        director: 'Quentin Tarantino',
        gender: 'Crime',
        year: 1994,
      ),
    ];
  }
}