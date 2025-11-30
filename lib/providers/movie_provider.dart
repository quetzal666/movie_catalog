import 'package:flutter/foundation.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';

class MovieProvider with ChangeNotifier {
  final MovieService _movieService = MovieService();
  List<Movie> _movies = [];

  List<Movie> get movies => _movies;

  // Cargar películas
  Future<void> loadMovies() async {
    _movies = await _movieService.getMovies();
    notifyListeners();
  }

  // Agregar película
  Future<void> addMovie(Movie movie) async {
    await _movieService.addMovie(movie);
    await loadMovies();
  }

  // Eliminar película
  Future<void> deleteMovie(String id) async {
    await _movieService.deleteMovie(id);
    await loadMovies();
  }

  // Agregar películas de ejemplo
  Future<void> addSampleMovies() async {
    await _movieService.addSampleMovies();
    await loadMovies();
  }
}