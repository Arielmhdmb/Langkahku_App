import 'package:flutter/material.dart';

import '../../data/mock/home_content.dart';
import '../../models/category.dart';
import '../../models/tutorial.dart';
import '../../models/user_profile.dart';

class TutorialRepository extends ChangeNotifier {
  TutorialRepository._();

  static final instance = TutorialRepository._();

  final List<Category> _categories = [...homeCategories];
  final List<Tutorial> _tutorials = [...popularTutorials];
  final Set<String> _favoriteIds = {};
  UserProfile? _user;
  int _nextId = 1;

  List<Category> get categories => List.unmodifiable(_categories);
  List<Tutorial> get tutorials => List.unmodifiable(_tutorials);
  List<Tutorial> get favorites => _tutorials
      .where((tutorial) => _favoriteIds.contains(tutorial.id))
      .toList();
  UserProfile? get user => _user;

  List<Tutorial> byCategory(String categoryId) => _tutorials
      .where((tutorial) => tutorial.categoryId == categoryId)
      .toList();

  List<Tutorial> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return tutorials;
    return _tutorials
        .where(
          (tutorial) =>
              tutorial.title.toLowerCase().contains(normalized) ||
              tutorial.summary.toLowerCase().contains(normalized),
        )
        .toList();
  }

  Tutorial? tutorialById(String id) {
    for (final tutorial in _tutorials) {
      if (tutorial.id == id) return tutorial;
    }
    return null;
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (!_favoriteIds.add(id)) _favoriteIds.remove(id);
    notifyListeners();
  }

  void signIn(String email, {String? name}) {
    final normalizedEmail = email.trim();
    final admin = normalizedEmail.toLowerCase().startsWith('admin');
    final localPart = normalizedEmail.split('@').first;
    _user = UserProfile(
      name: name?.trim().isNotEmpty == true
          ? name!.trim()
          : localPart.isEmpty
          ? 'Pengguna'
          : localPart,
      email: normalizedEmail,
      role: admin ? 'admin' : 'user',
    );
    notifyListeners();
  }

  void register(String name, String email) {
    _user = UserProfile(name: name.trim(), email: email.trim(), role: 'user');
    notifyListeners();
  }

  void signOut() {
    _user = null;
    notifyListeners();
  }

  void addTutorial({
    required String title,
    required String categoryId,
    required String difficulty,
    required String summary,
  }) {
    _tutorials.add(
      Tutorial(
        id: 'tutorial-${_nextId++}',
        categoryId: categoryId,
        title: title,
        difficulty: difficulty,
        summary: summary,
        updatedAt: DateTime.now().toIso8601String(),
        steps: const [
          TutorialStep(
            title: 'Langkah pertama',
            description: 'Konten langkah ini dapat dilengkapi melalui form edit berikutnya.',
          ),
        ],
      ),
    );
    notifyListeners();
  }

  void updateTutorial({
    required String id,
    required String title,
    required String categoryId,
    required String difficulty,
    required String summary,
  }) {
    final index = _tutorials.indexWhere((tutorial) => tutorial.id == id);
    if (index < 0) return;
    final current = _tutorials[index];
    _tutorials[index] = Tutorial(
      id: current.id,
      categoryId: categoryId,
      title: title,
      difficulty: difficulty,
      summary: summary,
      updatedAt: DateTime.now().toIso8601String(),
      steps: current.steps,
    );
    notifyListeners();
  }

  void deleteTutorial(String id) {
    _tutorials.removeWhere((tutorial) => tutorial.id == id);
    _favoriteIds.remove(id);
    notifyListeners();
  }

  void addCategory(String name) {
    _categories.add(
      Category(
        id: 'kategori-${_nextId++}',
        name: name,
        icon: Icons.category_outlined,
      ),
    );
    notifyListeners();
  }

  void updateCategory(String id, String name) {
    final index = _categories.indexWhere((category) => category.id == id);
    if (index < 0) return;
    final current = _categories[index];
    _categories[index] = Category(id: id, name: name, icon: current.icon);
    notifyListeners();
  }

  void deleteCategory(String id) {
    _categories.removeWhere((category) => category.id == id);
    notifyListeners();
  }
}
