class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.role,
  });

  final String name;
  final String email;
  final String role;

  bool get isAdmin => role == 'admin';
}
