import 'package:dio/dio.dart';

import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/movie_country.dart';

import 'package:cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

class MoviedbDatasource extends MoviesDatasource {
  final Dio dio;

  MoviedbDatasource({required String language})
    : dio = Dio(
        BaseOptions(
          baseUrl: 'https://api.themoviedb.org/3',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
          queryParameters: {
            'api_key': Environment.theMovieDbKey,
            'language': language,
          },
        ),
      );

  @override
  Future<List<Movie>> getNowPlaying({int page = 1, MovieCountry? country}) =>
      _getMovies(
        '/movie/now_playing',
        page: page,
        country: country,
        countrySortBy: 'primary_release_date.desc',
        releaseWindowDays: 45,
        releaseType: '2|3',
      );

  @override
  Future<List<Movie>> getPopular({int page = 1, MovieCountry? country}) =>
      _getMovies(
        '/movie/popular',
        page: page,
        country: country,
        countrySortBy: 'popularity.desc',
      );

  @override
  Future<List<Movie>> getUpcoming({int page = 1, MovieCountry? country}) =>
      _getMovies(
        '/movie/upcoming',
        page: page,
        country: country,
        countrySortBy: 'primary_release_date.asc',
        releaseWindowDays: 365,
        upcoming: true,
        releaseType: '2|3',
      );

  @override
  Future<List<Movie>> getTopRated({int page = 1, MovieCountry? country}) =>
      _getMovies(
        '/movie/top_rated',
        page: page,
        country: country,
        countrySortBy: 'vote_average.desc',
        minimumVoteCount: 200,
      );

  @override
  Future<List<Movie>> getPopularSeries({int page = 1}) =>
      _getSeries('/tv/popular', page: page);

  @override
  Future<List<Movie>> searchSeries(String query) =>
      _getSeries('/search/tv', query: query);

  Future<List<Movie>> _getSeries(
    String endpoint, {
    int page = 1,
    String? query,
  }) async {
    final response = await dio.get(
      endpoint,
      queryParameters: {'page': page, 'query': ?query},
    );
    final results =
        Map<String, dynamic>.from(response.data as Map)['results'] as List;

    return results
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .where((series) => (series['poster_path'] as String? ?? '').isNotEmpty)
        .map(_tvSeriesToMovie)
        .toList();
  }

  @override
  Future<Movie> getMovieById(String movieId) async {
    final response = await dio.get(
      '/movie/$movieId',
      queryParameters: const {'append_to_response': 'release_dates'},
    );
    final responseData = Map<String, dynamic>.from(response.data as Map);
    final details = MovieDetails.fromJson(responseData);
    return MovieMapper.movieDetailsToEntity(
      details,
      countryCertifications: _parseCountryCertifications(
        responseData['release_dates'],
      ),
    );
  }

  @override
  Future<List<Movie>> searchMovies(String query, {MovieCountry? country}) =>
      _getMovies('/search/movie', query: query, country: country);

  Future<List<Movie>> _getMovies(
    String endpoint, {
    int page = 1,
    String? query,
    MovieCountry? country,
    String? countrySortBy,
    int? releaseWindowDays,
    bool upcoming = false,
    String? releaseType,
    int? minimumVoteCount,
  }) async {
    final useCountryDiscover = country != null && query == null;
    final resolvedEndpoint = useCountryDiscover ? '/discover/movie' : endpoint;
    final queryParameters = <String, dynamic>{
      'page': page,
      if (country != null) 'region': country.code,
    };
    if (query != null) {
      queryParameters['query'] = query;
    }
    if (useCountryDiscover) {
      final today = DateTime.now();
      queryParameters.addAll({
        'with_origin_country': country.code,
        'sort_by': countrySortBy,
      });
      if (releaseType != null) {
        queryParameters['with_release_type'] = releaseType;
      }
      if (minimumVoteCount != null) {
        queryParameters['vote_count.gte'] = minimumVoteCount;
      }
      if (releaseWindowDays != null) {
        queryParameters['primary_release_date.gte'] = _formatDate(
          upcoming
              ? today.add(const Duration(days: 1))
              : today.subtract(Duration(days: releaseWindowDays)),
        );
        queryParameters['primary_release_date.lte'] = _formatDate(
          upcoming ? today.add(Duration(days: releaseWindowDays)) : today,
        );
      }
    }

    final response = await dio.get(
      resolvedEndpoint,
      queryParameters: queryParameters,
    );
    final movieDBResponse = MovieDbResponse.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );

    return movieDBResponse.results
        .where((movie) => movie.posterPath.isNotEmpty)
        .map(MovieMapper.movieDBToEntity)
        .toList();
  }

  static String _formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static Movie _tvSeriesToMovie(Map<String, dynamic> series) {
    final firstAirDate = DateTime.tryParse(
      series['first_air_date'] as String? ?? '',
    );
    final posterPath = series['poster_path'] as String? ?? '';
    final backdropPath = series['backdrop_path'] as String? ?? '';

    return Movie(
      adult: false,
      backdropPath: backdropPath.isEmpty
          ? 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg'
          : 'https://image.tmdb.org/t/p/w500$backdropPath',
      genreIds: (series['genre_ids'] as List? ?? const [])
          .map((id) => id.toString())
          .toList(),
      id: series['id'] as int,
      originalLanguage: series['original_language'] as String? ?? '',
      originalTitle:
          series['original_name'] as String? ?? series['name'] as String? ?? '',
      overview: series['overview'] as String? ?? '',
      popularity: (series['popularity'] as num?)?.toDouble() ?? 0,
      posterPath: 'https://image.tmdb.org/t/p/w500$posterPath',
      releaseDate: firstAirDate ?? DateTime(1900),
      title: series['name'] as String? ?? '',
      video: false,
      voteAverage: (series['vote_average'] as num?)?.toDouble() ?? 0,
      voteCount: series['vote_count'] as int? ?? 0,
    );
  }

  static Map<String, String> _parseCountryCertifications(dynamic data) {
    if (data is! Map) return const {};
    final results = data['results'];
    if (results is! List) return const {};

    final certifications = <String, String>{};
    for (final result in results) {
      if (result is! Map) continue;
      final country = Map<String, dynamic>.from(result);
      final code = country['iso_3166_1'];
      final releaseDates = country['release_dates'];
      if (code is! String || releaseDates is! List) continue;

      for (final releaseDate in releaseDates) {
        if (releaseDate is! Map) continue;
        final certification = releaseDate['certification'];
        if (certification is String && certification.trim().isNotEmpty) {
          certifications[code] = certification.trim();
          break;
        }
      }
    }

    return certifications;
  }
}
