import 'dart:async';

import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:cinemapedia/presentation/providers/app_settings_provider.dart';
import 'package:cinemapedia/presentation/widgets/shared/country_filter_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CinemapediaDrawer extends ConsumerWidget {
  const CinemapediaDrawer({super.key});

  void _navigate(BuildContext context, String location) {
    Navigator.of(context).pop();
    context.go(location);
  }

  Future<void> _savePreference(
    BuildContext context,
    Future<void> Function() save,
  ) async {
    try {
      await save();
    } on StateError {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.strings.preferenceSaveError)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final strings = context.strings;
    final settings = ref.watch(appSettingsProvider);

    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: colors.primaryContainer),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Cinemapedia',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text(strings.home),
              onTap: () => _navigate(context, '/home/0'),
            ),
            ListTile(
              leading: const Icon(Icons.category_outlined),
              title: Text(strings.categories),
              onTap: () => _navigate(context, '/home/1'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite_outline),
              title: Text(strings.favorites),
              onTap: () => _navigate(context, '/home/2'),
            ),
            ListTile(
              leading: const Icon(Icons.movie_filter_outlined),
              title: Text(strings.section15),
              onTap: () => _navigate(context, '/home/3'),
            ),
            ListTile(
              leading: const Icon(Icons.live_tv_outlined),
              title: Text(strings.series),
              onTap: () => _navigate(context, '/home/4'),
            ),
            const Divider(),
            SwitchListTile(
              secondary: Icon(
                settings.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
              title: Text(
                settings.isDarkMode ? strings.darkMode : strings.lightMode,
              ),
              value: settings.isDarkMode,
              onChanged: (isDarkMode) {
                unawaited(
                  _savePreference(
                    context,
                    () => ref
                        .read(appSettingsProvider.notifier)
                        .setDarkMode(isDarkMode),
                  ),
                );
              },
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                strings.countryAndLanguage,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: CountryFilterSelector(),
            ),
          ],
        ),
      ),
    );
  }
}
