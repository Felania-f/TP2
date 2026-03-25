import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/movie.dart';
import '../../providers.dart';

class MovieController extends AsyncNotifier<List<Movie>> {
  
  @override
  Future<List<Movie>> build() async {
    final repository = ref.read(movieRepositoryProvider);
    
    return await repository.getMovies();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(movieRepositoryProvider);
      return await repository.getMovies();
    });
  }
}