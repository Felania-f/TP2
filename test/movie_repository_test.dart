import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:star_wars_app/data/repository/movie_repository.dart';
import 'mocks.dart';

void main() {
  late MovieApiMock movieApiMock;
  late MovieRepository movieRepository;

  setUp(() {
    movieApiMock = MovieApiMock();
    movieRepository = MovieRepository(movieApi: movieApiMock);
  });

  group('MovieRepository Tests', () {
    test('getMovies should return a list of movies', () async {
      final mockData = [
        {
          'title': 'A New Hope',
          'episode_id': 4,
          'opening_crawl': 'It is a period of civil war...',
          'director': 'George Lucas',
          'producer': 'Gary Kurtz, Rick McCallum',
          'release_date': '1977-05-25',
        },
        {
          'title': 'The Empire Strikes Back',
          'episode_id': 5,
          'opening_crawl': 'It is a dark time...',
          'director': 'Irvin Kershner',
          'producer': 'Gary Kurtz, Rick McCallum',
          'release_date': '1980-05-17',
        },
      ];

      when(() => movieApiMock.getMovies())
          .thenAnswer((_) async => mockData);

      final movies = await movieRepository.getMovies();

      expect(movies.length, 2);
      expect(movies[0].title, 'A New Hope');
      expect(movies[0].episodeId, 4);
      expect(movies[1].title, 'The Empire Strikes Back');
      
      verify(() => movieApiMock.getMovies()).called(1);
    });

    test('getMovieById should return a single movie', () async {
      final mockData = {
        'title': 'A New Hope',
        'episode_id': 4,
        'opening_crawl': 'It is a period of civil war...',
        'director': 'George Lucas',
        'producer': 'Gary Kurtz, Rick McCallum',
        'release_date': '1977-05-25',
      };

      when(() => movieApiMock.getMovieById(4))
          .thenAnswer((_) async => mockData);

      final movie = await movieRepository.getMovieById(4);

      expect(movie.title, 'A New Hope');
      expect(movie.episodeId, 4);
      expect(movie.director, 'George Lucas');
      
      verify(() => movieApiMock.getMovieById(4)).called(1);
    });
  });
}