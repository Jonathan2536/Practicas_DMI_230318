import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cinemapedia/config/localization/app_strings.dart';


class CustomBottomNavigation extends StatelessWidget {

  final int currentIndex;

  const CustomBottomNavigation({
    super.key, 
    required this.currentIndex
  });

  void onItemTapped( BuildContext context, int index ) {
    // context.go('');
    switch(index) {
      case 0:
        context.go('/home/0');
        break;
      
      case 1:
        context.go('/home/1');
        break;

      case 2:
        context.go('/home/2');
        break;
    }
  }


  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (value) => onItemTapped(context, value),
      elevation: 0,
      items: [
        BottomNavigationBarItem(
          icon: Icon( Icons.home_max ),
          label: context.strings.home
        ),
        BottomNavigationBarItem(
          icon: Icon( Icons.label_outline ),
          label: context.strings.categories
        ),
        BottomNavigationBarItem(
          icon: Icon( Icons.favorite_outline ),
          label: context.strings.favorites
        ),
      ]
    );
  }
}