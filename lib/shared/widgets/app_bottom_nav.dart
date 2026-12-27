import 'package:flutter/material.dart';

import '../../app/router.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      height: 68,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFE5F0FF),
      onDestinationSelected: (index) {
        final route = switch (index) {
          1 => AppRoutes.favorites,
          2 => AppRoutes.profile,
          _ => AppRoutes.home,
        };
        if (index != selectedIndex) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Beranda',
        ),
        NavigationDestination(
          icon: Icon(Icons.bookmark_border),
          selectedIcon: Icon(Icons.bookmark),
          label: 'Favorit',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }
}
