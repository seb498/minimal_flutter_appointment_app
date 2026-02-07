class User {
  final String username;
  final String password;
  final String name;
  final String role; // 'patient' or 'doctor'

  User({
    required this.username,
    required this.password,
    required this.name,
    required this.role,
  });
}
