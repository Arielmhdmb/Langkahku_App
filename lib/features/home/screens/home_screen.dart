import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../../../models/category.dart';
import '../../../models/tutorial.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../widgets/category_grid.dart';
import '../widgets/popular_tutorial_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _repository = TutorialRepository.instance;

  void _openCategory(Category category) {
    Navigator.pushNamed(
      context,
      AppRoutes.tutorialList,
      arguments: TutorialListArgs(category: category),
    );
  }

  void _openTutorial(Tutorial tutorial) {
    Navigator.pushNamed(context, AppRoutes.tutorialDetail, arguments: tutorial);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              sliver: SliverList.list(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 22),
                  _buildSearchField(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Kategori'),
                  const SizedBox(height: 12),
                  AnimatedBuilder(
                    animation: _repository,
                    builder: (context, _) => CategoryGrid(
                      categories: _repository.categories,
                      onCategoryTap: _openCategory,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Populer'),
                  const SizedBox(height: 10),
                  AnimatedBuilder(
                    animation: _repository,
                    builder: (context, _) => PopularTutorialList(
                      tutorials: _repository.tutorials.take(2).toList(),
                      onTutorialTap: _openTutorial,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'LangkahKu',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _repository,
          builder: (context, _) {
            if (_repository.user != null) {
              return IconButton.filledTonal(
                tooltip: 'Buka profil',
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.profile),
                icon: const Icon(Icons.person_outline),
              );
            }
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.login),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF303030),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: const Size(44, 44),
                  ),
                  child: const Text('Login'),
                ),
                const SizedBox(width: 4),
                FilledButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.register),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF2F80ED),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    minimumSize: const Size(72, 42),
                  ),
                  child: const Text('Sign Up'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      textInputAction: TextInputAction.search,
      onSubmitted: (query) {
        Navigator.pushNamed(
          context,
          AppRoutes.tutorialList,
          arguments: TutorialListArgs(query: query.trim()),
        );
      },
      decoration: InputDecoration(
        hintText: 'Cari tutorial...',
        hintStyle: const TextStyle(color: Color(0xFF777777)),
        prefixIcon: const Icon(Icons.search, color: Color(0xFF666666)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Color(0xFFD0D0C8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Color(0xFF2F80ED), width: 1.5),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
    );
  }

  Widget _buildBottomNavigation() {
    return const AppBottomNav(selectedIndex: 0);
  }
}
