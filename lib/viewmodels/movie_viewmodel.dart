import 'package:arch_mvmm/models/movies_model.dart';
import 'package:arch_mvmm/services/movie_service.dart';
import 'package:flutter/foundation.dart';

class MovieViewModel extends ChangeNotifier {

  final MovieService _movieService = MovieService();
  List<Movie> _movies = [];
  bool _isLoading = false;
  List<Movie> get movies => _movies;
  bool get isLoading => _isLoading;

  Future<void> fetchMovies()async{

    _isLoading = true;
    notifyListeners();

    _movies = await _movieService.fetchMovies();

    _isLoading = false;
    notifyListeners();

  }







}
