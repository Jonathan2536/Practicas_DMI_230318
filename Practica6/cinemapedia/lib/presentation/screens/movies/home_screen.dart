import 'package:cinemapedia/presentation/views/views.dart';
import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:cinemapedia/presentation/widgets/shared/custom_bottom_navigation.dart';
import 'package:cinemapedia/presentation/widgets/shared/cinemapedia_drawer.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home-screen';

  final int pageIndex;

  const HomeScreen({super.key, required this.pageIndex});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = pageIndex >= 0 && pageIndex <= 4 ? pageIndex : 0;
    final Widget page = switch (selectedIndex) {
      1 => Center(child: Text(AppStrings.of(context).categoriesComingSoon)),
      2 => const FavoritesView(),
      3 => const Section15View(),
      4 => const SeriesView(),
      _ => const HomeView(),
    };

    return Scaffold(
      body: page,
      drawer: const CinemapediaDrawer(),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: selectedIndex <= 2 ? selectedIndex : 0,
      ),
    );
  }
}
