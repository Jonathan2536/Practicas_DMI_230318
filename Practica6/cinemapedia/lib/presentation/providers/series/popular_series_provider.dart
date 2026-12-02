import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final popularSeriesProvider =
    StateNotifierProvider<MoviesNotifier, MoviesState>((ref) {
      final repository = ref.watch(movieRepositoryProvider);
      return MoviesNotifier(
        fetchMoreMovies: ({int page = 1, MovieCountry? country}) =>
            repository.getPopularSeries(page: page),
      );
    });
