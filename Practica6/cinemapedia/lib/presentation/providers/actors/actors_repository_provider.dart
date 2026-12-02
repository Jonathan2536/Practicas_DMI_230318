import 'package:cinemapedia/infrastructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:cinemapedia/presentation/providers/app_settings_provider.dart';

// Este repositorio es inmutable
final actorsRepositoryProvider = Provider((ref) {
  final languageCode = ref.watch(
    appSettingsProvider.select((settings) => settings.languageCode),
  );
  return ActorRepositoryImpl(
    ActorMovieDbDatasource(language: AppStrings.tmdbLanguageFor(languageCode)),
  );
});
