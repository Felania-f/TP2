import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/api/movie_api.dart';
import 'data/repository/movie_repository.dart';
import 'domain/models/movie.dart';
import 'presentation/controller/movie_controller.dart';

final movieApiProvider = Provider<MovieApi>((ref) {
  return MovieApi();
});

final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  final api = ref.read(movieApiProvider);
  return MovieRepository(movieApi: api);
});

final movieControllerProvider = AsyncNotifierProvider<MovieController, List<Movie>>(() {
  return MovieController();
});