import 'package:flutter/material.dart';

import '../features/admin/screens/admin_home_screen.dart';
import '../features/admin/screens/category_form_screen.dart';
import '../features/admin/screens/tutorial_form_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/favorites/screens/favorites_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/tutorial/screens/tutorial_detail_screen.dart';
import '../features/tutorial/screens/tutorial_list_screen.dart';
import '../data/repositories/tutorial_repository.dart';
import '../models/category.dart';
import '../models/tutorial.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const tutorialList = '/tutorials';
  static const tutorialDetail = '/tutorial';
  static const favorites = '/favorites';
  static const profile = '/profile';
  static const login = '/login';
  static const register = '/register';
  static const admin = '/admin';
  static const tutorialForm = '/admin/tutorial';
  static const categoryForm = '/admin/category';
}

Route<dynamic> generateRoute(RouteSettings settings) {
  final args = settings.arguments;
  final isAdminRoute =
      settings.name == AppRoutes.admin ||
      settings.name == AppRoutes.tutorialForm ||
      settings.name == AppRoutes.categoryForm;
  if (isAdminRoute && TutorialRepository.instance.user?.isAdmin != true) {
    return MaterialPageRoute<void>(
      builder: (_) => const ProfileScreen(),
      settings: settings,
    );
  }
  final page = switch (settings.name) {
    AppRoutes.home => const HomeScreen(),
    AppRoutes.tutorialList => _tutorialListPage(args),
    AppRoutes.tutorialDetail => TutorialDetailScreen(
      tutorial: args! as Tutorial,
    ),
    AppRoutes.favorites => const FavoritesScreen(),
    AppRoutes.profile => const ProfileScreen(),
    AppRoutes.login => const LoginScreen(),
    AppRoutes.register => const RegisterScreen(),
    AppRoutes.admin => const AdminHomeScreen(),
    AppRoutes.tutorialForm => TutorialFormScreen(
      tutorial: args is Tutorial ? args : null,
    ),
    AppRoutes.categoryForm => CategoryFormScreen(
      category: args is Category ? args : null,
    ),
    _ => const HomeScreen(),
  };
  return MaterialPageRoute<void>(builder: (_) => page, settings: settings);
}

Widget _tutorialListPage(Object? args) {
  final listArgs = args is TutorialListArgs ? args : const TutorialListArgs();
  return TutorialListScreen(category: listArgs.category, query: listArgs.query);
}

class TutorialListArgs {
  const TutorialListArgs({this.category, this.query});

  final Category? category;
  final String? query;
}
