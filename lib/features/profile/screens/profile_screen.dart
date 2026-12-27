import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../../data/repositories/tutorial_repository.dart';
import '../../../shared/widgets/app_bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = TutorialRepository.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: AnimatedBuilder(
        animation: repository,
        builder: (context, _) {
          final user = repository.user;
          if (user == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 36,
                      child: Icon(Icons.person_outline, size: 38),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Masuk ke akun LangkahKu',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Login diperlukan untuk mengelola profil dan menyimpan tutorial favorit.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.login),
                      child: const Text('Login'),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.register),
                      child: const Text('Buat akun'),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                color: Colors.white,
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: const Text('Peran'),
                subtitle: Text(user.isAdmin ? 'Admin' : 'Pengguna'),
              ),
              if (user.isAdmin)
                ListTile(
                  leading: const Icon(Icons.admin_panel_settings_outlined),
                  title: const Text('Pengelolaan konten'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.admin),
                ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Keluar'),
                onTap: () {
                  repository.signOut();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kamu sudah keluar.')),
                  );
                },
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: const AppBottomNav(selectedIndex: 2),
    );
  }
}
