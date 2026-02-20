import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const DUMMY_API_KEY = "12345-INSECURE-API-KEY";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: LoginScreen());
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _storeInsecureToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('session_token', 'SECRET_INSECURE_TOKEN_123');
    debugPrint("Token stored in SharedPreferences (Insecure)");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await _storeInsecureToken();
            if (context.mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Dashboard()),
              );
            }
          },
          child: const Text("Login"),
        ),
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: const Center(child: Text("Welcome to the Dashboard")),
    );
  }
}
