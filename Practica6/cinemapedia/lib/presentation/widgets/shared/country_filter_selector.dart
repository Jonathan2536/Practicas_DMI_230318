import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:cinemapedia/presentation/providers/filters/movie_country_provider.dart';
import 'package:cinemapedia/presentation/providers/app_settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountryFilterSelector extends ConsumerWidget {
  const CountryFilterSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCountry = ref.watch(selectedMovieCountryProvider);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilterChip(
          avatar: const Text('🌍'),
          label: Text(context.strings.allCountries),
          selected: selectedCountry == null,
          onSelected: (_) {
            ref.read(selectedMovieCountryProvider.notifier).state = null;
          },
        ),
        for (final country in MovieCountry.supported)
          FilterChip(
            avatar: Text(country.flag),
            label: Text(
              context.strings.countryShortName(country.code, country.shortName),
            ),
            tooltip: context.strings.countryLanguageTooltip(
              country.code,
              country.name,
            ),
            selected: selectedCountry == country,
            onSelected: (_) async {
              ref.read(selectedMovieCountryProvider.notifier).state = country;
              final language = AppStrings.languageForCountry(country.code);
              if (language == null) return;
              try {
                await ref
                    .read(appSettingsProvider.notifier)
                    .setLanguage(language.code);
              } on StateError {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.strings.preferenceSaveError),
                  ),
                );
              }
            },
          ),
      ],
    );
  }
}
