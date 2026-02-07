import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user.dart';
import 'patient_home_screen.dart';
import 'doctor_home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  String? _error;

  void _login() {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // Ensure both fields are filled
    if (username.isEmpty || password.isEmpty) {
      setState(() {
        _error = "Please enter username and password";
      });
      return;
    }

    final User? user = _authService.login(username, password);

    if (user == null) {
      setState(() {
        _error = "Invalid username or password";
      });
    } else {
      // Clear any previous error
      setState(() {
        _error = null;
      });

      // Navigate based on role
      if (user.role == 'patient') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => PatientHomeScreen(currentUser: user),
          ),
        );
      } else if (user.role == 'doctor') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DoctorHomeScreen(currentUser: user),
          ),
        );
      } else {
        // Fallback if role is missing
        setState(() {
          _error = "User role is invalid";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Appointment App Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _login, child: const Text("Login")),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }
}
