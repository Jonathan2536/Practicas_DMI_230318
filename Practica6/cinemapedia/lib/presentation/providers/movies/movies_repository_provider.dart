import 'package:cinemapedia/infrastructure/datasources/moviedb_datasource.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_impl.dart';
import 'package:cinemapedia/presentation/providers/app_settings_provider.dart';
import 'package:cinemapedia/config/localization/app_strings.dart';

// Este repositorio es inmutable
final movieRepositoryProvider = Provider((ref) {
  final languageCode = ref.watch(
    appSettingsProvider.select((settings) => settings.languageCode),
  );
  return MovieRepositoryImpl(
    MoviedbDatasource(language: AppStrings.tmdbLanguageFor(languageCode)),
  );
});
