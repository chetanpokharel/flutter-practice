import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/login_viewmodel.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final login = context.watch<LoginViewModel>();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 30, 151, 211),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock, size: 70, color: Colors.blue),
                const SizedBox(height: 12),
                const Text(
                  'Practice App',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: login.userNameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                ValueListenableBuilder<bool>(
                  valueListenable: login.obscureText,
                  builder: (context, hidden, child) {
                    return TextField(
                      controller: login.passwordController,
                      obscureText: hidden,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          onPressed: login.onEyePressed,
                          icon: Icon(
                            hidden ? Icons.visibility_off : Icons.visibility,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: login.loading ? null : () => _onLogin(context),
                    child: login.loading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Login'),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Try: admin / password',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onLogin(BuildContext context) async {
    final login = context.read<LoginViewModel>();

    if (login.userNameController.text.trim().isEmpty) {
      _showMessage(context, 'Username cannot be empty');
      return;
    }
    if (login.passwordController.text.isEmpty) {
      _showMessage(context, 'Password cannot be empty');
      return;
    }

    final bool success = await login.getLogin();

    if (!context.mounted) return;

   // if (success) {
      //_showMessage(context, 'Welcome, ${login.user?.name}');
   // } else {
      
       if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage(user: login.user!)),
      );
    } else {
      _showMessage(context, login.errorMessage ?? 'Something went wrong');
    }
  }

  void _showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}