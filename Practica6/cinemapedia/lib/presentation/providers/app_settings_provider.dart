import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw StateError('SharedPreferences has not been configured.'),
);

final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettings>((ref) {
      return AppSettingsNotifier(ref.watch(sharedPreferencesProvider));
    });

class AppSettings {
  final String languageCode;
  final bool isDarkMode;

  const AppSettings({required this.languageCode, required this.isDarkMode});

  AppSettings copyWith({String? languageCode, bool? isDarkMode}) => AppSettings(
    languageCode: languageCode ?? this.languageCode,
    isDarkMode: isDarkMode ?? this.isDarkMode,
  );
}

class AppSettingsNotifier extends StateNotifier<AppSettings> {
  static const _languageKey = 'app_language';
  static const _darkModeKey = 'app_dark_mode';

  final SharedPreferences _preferences;

  AppSettingsNotifier(this._preferences)
    : super(
        AppSettings(
          languageCode: _preferences.getString(_languageKey) ?? 'es',
          isDarkMode: _preferences.getBool(_darkModeKey) ?? false,
        ),
      );

  Future<void> setLanguage(String languageCode) async {
    if (!AppStrings.supportsLanguage(languageCode)) {
      throw ArgumentError.value(languageCode, 'languageCode');
    }
    if (languageCode == state.languageCode) return;
    if (!await _preferences.setString(_languageKey, languageCode)) {
      throw StateError('Could not persist the selected language.');
    }
    state = state.copyWith(languageCode: languageCode);
  }

  Future<void> setDarkMode(bool isDarkMode) async {
    if (isDarkMode == state.isDarkMode) return;
    if (!await _preferences.setBool(_darkModeKey, isDarkMode)) {
      throw StateError('Could not persist the selected theme.');
    }
    state = state.copyWith(isDarkMode: isDarkMode);
  }
}
