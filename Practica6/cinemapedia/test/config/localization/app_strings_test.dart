import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('existing country flags map to their UI languages', () {
    expect(AppStrings.languageForCountry('US')?.code, 'en');
    expect(AppStrings.languageForCountry('MX')?.code, 'es');
    expect(AppStrings.languageForCountry('DE')?.code, 'de');
    expect(AppStrings.languageForCountry('JP')?.code, 'ja');
  });

  test(
    'each configured language has translated navigation and action labels',
    () {
      for (final language in AppStrings.supportedLanguages) {
        final strings = AppStrings(Locale(language.code));

        expect(strings.home, isNotEmpty, reason: language.code);
        expect(strings.categories, isNotEmpty, reason: language.code);
        expect(strings.favorites, isNotEmpty, reason: language.code);
        expect(strings.section15, isNotEmpty, reason: language.code);
        expect(strings.retry, isNotEmpty, reason: language.code);
        expect(strings.series, isNotEmpty, reason: language.code);
        expect(strings.filterByCountry, isNotEmpty, reason: language.code);
        expect(strings.countryAndLanguage, isNotEmpty, reason: language.code);
        expect(strings.allCountries, isNotEmpty, reason: language.code);
        expect(strings.language, isNotEmpty, reason: language.code);
        expect(strings.lightMode, isNotEmpty, reason: language.code);
        expect(strings.darkMode, isNotEmpty, reason: language.code);
        expect(strings.openMenu, isNotEmpty, reason: language.code);
        expect(strings.categoriesComingSoon, isNotEmpty, reason: language.code);
        expect(strings.favoritesEmpty, isNotEmpty, reason: language.code);
        expect(strings.cinemas, isNotEmpty, reason: language.code);
        expect(strings.upcoming, isNotEmpty, reason: language.code);
        expect(strings.thisMonth, isNotEmpty, reason: language.code);
        expect(strings.popular, isNotEmpty, reason: language.code);
        expect(strings.topRated, isNotEmpty, reason: language.code);
        expect(strings.allTime, isNotEmpty, reason: language.code);
        expect(strings.scrollToTop, isNotEmpty, reason: language.code);
        expect(strings.moviesLoadError, isNotEmpty, reason: language.code);
        expect(strings.searchMovies, isNotEmpty, reason: language.code);
        expect(strings.searchSeries, isNotEmpty, reason: language.code);
        expect(strings.close, isNotEmpty, reason: language.code);
        expect(strings.movie, isNotEmpty, reason: language.code);
        expect(strings.countryAndRating, isNotEmpty, reason: language.code);
        expect(strings.noRating, isNotEmpty, reason: language.code);
        expect(
          strings.noCountryRating('Japan'),
          isNotEmpty,
          reason: language.code,
        );
        expect(strings.synopsisUnavailable, isNotEmpty, reason: language.code);
        expect(strings.cast, isNotEmpty, reason: language.code);
        expect(strings.section15Description, isNotEmpty, reason: language.code);
        expect(strings.globalCatalog, isNotEmpty, reason: language.code);
        expect(strings.seriesLoadError, isNotEmpty, reason: language.code);
        expect(strings.seriesEmpty, isNotEmpty, reason: language.code);
        expect(
          strings.favoriteUpdated('Title'),
          isNotEmpty,
          reason: language.code,
        );
        expect(strings.preferenceSaveError, isNotEmpty, reason: language.code);
        expect(strings.pleaseWait, isNotEmpty, reason: language.code);
        expect(strings.loading, isNotEmpty, reason: language.code);
        expect(strings.loadingMessages, isNotEmpty, reason: language.code);
        expect(
          strings.countryName('US', 'US'),
          isNotEmpty,
          reason: language.code,
        );
        expect(
          strings.countryShortName('US', 'US'),
          isNotEmpty,
          reason: language.code,
        );
        expect(
          AppStrings.tmdbLanguageFor(language.code),
          language.tmdbCode,
          reason: language.code,
        );
        expect(
          HumanFormats.decimal(7.5, locale: language.code),
          isNotEmpty,
          reason: language.code,
        );
        expect(
          HumanFormats.number(1250, locale: language.code),
          isNotEmpty,
          reason: language.code,
        );
      }
    },
  );
}
