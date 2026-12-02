import 'package:cinemapedia/presentation/providers/app_settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('restores saved language and theme preferences', () async {
    SharedPreferences.setMockInitialValues({
      'app_language': 'fr',
      'app_dark_mode': true,
    });
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    expect(container.read(appSettingsProvider).languageCode, 'fr');
    expect(container.read(appSettingsProvider).isDarkMode, isTrue);
  });

  test('persists language and theme updates locally', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    await container.read(appSettingsProvider.notifier).setLanguage('pt');
    await container.read(appSettingsProvider.notifier).setDarkMode(true);

    expect(preferences.getString('app_language'), 'pt');
    expect(preferences.getBool('app_dark_mode'), isTrue);
    expect(container.read(appSettingsProvider).languageCode, 'pt');
    expect(container.read(appSettingsProvider).isDarkMode, isTrue);
  });
}
