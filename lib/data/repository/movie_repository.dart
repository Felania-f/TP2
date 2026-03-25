import '../../domain/models/movie.dart';
import '../api/movie_api.dart';

class MovieRepository {
  final MovieApi movieApi;

  MovieRepository({required this.movieApi});

  Future<List<Movie>> getMovies() async {
    final List<Map<String, dynamic>> rawData = await movieApi.getMovies();
    return rawData.map((json) => Movie.fromJson(json)).toList();
  }

  Future<Movie> getMovieById(int id) async {
    final Map<String, dynamic> rawData = await movieApi.getMovieById(id);
    return Movie.fromJson(rawData);
  }
}