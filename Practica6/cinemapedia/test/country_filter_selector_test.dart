import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/filters/movie_country_provider.dart';
import 'package:cinemapedia/presentation/providers/app_settings_provider.dart';
import 'package:cinemapedia/presentation/widgets/shared/country_filter_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('selecting a flag updates the global movie country', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'app_language': 'en'});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          locale: Locale('es'),
          supportedLocales: [Locale('es')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(body: CountryFilterSelector()),
        ),
      ),
    );

    await tester.tap(find.text('MÉX'));
    await tester.pumpAndSettle();

    expect(container.read(selectedMovieCountryProvider), MovieCountry.mexico);
    expect(container.read(appSettingsProvider).languageCode, 'es');
    expect(preferences.getString('app_language'), 'es');
    expect(find.text('🇺🇸'), findsOneWidget);
    expect(find.text('🇩🇪'), findsOneWidget);
    expect(find.text('🇯🇵'), findsOneWidget);
  });
}
