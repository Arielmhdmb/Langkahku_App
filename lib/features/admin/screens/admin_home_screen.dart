import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../../data/repositories/tutorial_repository.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _tab = 0;
  final _repository = TutorialRepository.instance;

  Future<void> _confirmDelete({
    required String title,
    required VoidCallback onDelete,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus item?'),
        content: Text('"$title" akan dihapus dari data contoh.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed == true) onDelete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola konten'),
        actions: [
          IconButton(
            tooltip: 'Keluar admin',
            onPressed: () {
              _repository.signOut();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.home,
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _repository,
        builder: (context, _) {
          if (_tab == 0) return _tutorials();
          return _categories();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(
          context,
          _tab == 0 ? AppRoutes.tutorialForm : AppRoutes.categoryForm,
        ),
        icon: const Icon(Icons.add),
        label: Text(_tab == 0 ? 'Tutorial' : 'Kategori'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Tutorial',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            label: 'Kategori',
          ),
        ],
        onDestinationSelected: (index) => setState(() => _tab = index),
      ),
    );
  }

  Widget _tutorials() {
    final tutorials = _repository.tutorials;
    if (tutorials.isEmpty) {
      return const Center(
        child: Text('Belum ada tutorial. Tambahkan tutorial baru.'),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: tutorials
          .map(
            (tutorial) => Card(
              child: ListTile(
                title: Text(tutorial.title),
                subtitle: Text(tutorial.difficulty),
                leading: const Icon(Icons.menu_book_outlined),
                trailing: PopupMenuButton<String>(
                  onSelected: (action) {
                    if (action == 'edit') {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.tutorialForm,
                        arguments: tutorial,
                      );
                    } else {
                      _confirmDelete(
                        title: tutorial.title,
                        onDelete: () => _repository.deleteTutorial(tutorial.id),
                      );
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Hapus')),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _categories() {
    final categories = _repository.categories;
    if (categories.isEmpty) {
      return const Center(
        child: Text('Belum ada kategori. Tambahkan kategori baru.'),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: categories
          .map(
            (category) => Card(
              child: ListTile(
                title: Text(category.name),
                leading: Icon(category.icon),
                trailing: PopupMenuButton<String>(
                  onSelected: (action) {
                    if (action == 'edit') {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.categoryForm,
                        arguments: category,
                      );
                    } else {
                      _confirmDelete(
                        title: category.name,
                        onDelete: () => _repository.deleteCategory(category.id),
                      );
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Hapus')),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
