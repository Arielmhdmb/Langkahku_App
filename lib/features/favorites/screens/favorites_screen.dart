import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../../tutorial/widgets/tutorial_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = TutorialRepository.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: AnimatedBuilder(
        animation: repository,
        builder: (context, _) {
          final favorites = repository.favorites;
          if (repository.user == null) {
            return _EmptyFavorites(
              title: 'Masuk untuk menyimpan favorit',
              description: 'Simpan tutorial yang ingin kamu baca lagi.',
              buttonLabel: 'Login',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            );
          }
          if (favorites.isEmpty) {
            return _EmptyFavorites(
              title: 'Belum ada favorit',
              description:
                  'Jelajahi tutorial lalu simpan yang ingin kamu ikuti.',
              buttonLabel: 'Jelajahi tutorial',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.home),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(20),
            children: favorites
                .map(
                  (tutorial) => TutorialCard(
                    tutorial: tutorial,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.tutorialDetail,
                      arguments: tutorial,
                    ),
                  ),
                )
                .toList(),
          );
        },
      ),
      bottomNavigationBar: const AppBottomNav(selectedIndex: 1),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites({
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
  });

  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.bookmark_border,
              size: 56,
              color: Color(0xFF777777),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(description, textAlign: TextAlign.center),
            const SizedBox(height: 18),
            FilledButton(onPressed: onPressed, child: Text(buttonLabel)),
          ],
        ),
      ),
    );
  }
}
