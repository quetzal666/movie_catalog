import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';

class MovieService {
  static const String _moviesKey = 'movies';

  // Obtener todas las películas
  Future<List<Movie>> getMovies() async {
    final prefs = await SharedPreferences.getInstance();
    final moviesJson = prefs.getStringList(_moviesKey) ?? [];
    
    return moviesJson.map((json) => Movie.fromMap(jsonDecode(json))).toList();
  }

  // Agregar nueva película
  Future<void> addMovie(Movie movie) async {
    final prefs = await SharedPreferences.getInstance();
    final movies = await getMovies();
    
    movies.add(movie);
    await _saveMovies(movies);
  }

  // Eliminar película
  Future<void> deleteMovie(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final movies = await getMovies();
    
    movies.removeWhere((movie) => movie.id == id);
    await _saveMovies(movies);
  }

  // Guardar lista de películas
  Future<void> _saveMovies(List<Movie> movies) async {
    final prefs = await SharedPreferences.getInstance();
    final moviesJson = movies.map((movie) => jsonEncode(movie.toMap())).toList();
    
    await prefs.setStringList(_moviesKey, moviesJson);
  }

  // Datos de ejemplo
  Future<void> addSampleMovies() async {
    final sampleMovies = [
      Movie(
        id: '1',
        title: 'El Padrino',
        year: 1972,
        director: 'Francis Ford Coppola',
        genre: 'Drama, Crimen',
        synopsis: 'La historia de la familia Corleone, una de las más poderosas familias mafiosas de Nueva York.',
        imageUrl: 'https://via.placeholder.com/200x300/000000/FFFFFF?text=El+Padrino',
      ),
      Movie(
        id: '2',
        title: 'Pulp Fiction',
        year: 1994,
        director: 'Quentin Tarantino',
        genre: 'Crimen, Drama',
        synopsis: 'Las vidas de dos matones, un boxeador y varios criminales se entrelazan en Los Ángeles.',
        imageUrl: 'https://via.placeholder.com/200x300/000000/FFFFFF?text=Pulp+Fiction',
      ),
      Movie(
        id: '3',
        title: 'El Señor de los Anillos: La Comunidad del Anillo',
        year: 2001,
        director: 'Peter Jackson',
        genre: 'Fantasía, Aventura',
        synopsis: 'Un hobbit recibe un anillo con poderes y debe destruirlo antes de que caiga en manos del mal.',
        imageUrl: 'https://via.placeholder.com/200x300/000000/FFFFFF?text=LOTR',
      ),
    ];

    for (final movie in sampleMovies) {
      await addMovie(movie);
    }
  }
}