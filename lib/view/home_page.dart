import 'package:flutter/material.dart';
import '../model/user_model.dart';
import 'login_page.dart';  

class HomePage extends StatelessWidget {
  final UserModel user;

  const HomePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            Text('Welcome, ${user.name}', style: const TextStyle(fontSize: 24)),
            Text('User ID: ${user.userId}'),

            const SizedBox(height: 24),        // NEW: gap
ElevatedButton(                    // NEW: logout button
  onPressed: () {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  },
  child: const Text('Logout'),
),
            
          ],
        ),
      ),
    );
  }
}


