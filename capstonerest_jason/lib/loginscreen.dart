import 'package:capstonerest_jason/appdrawer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:capstonerest_jason/loginstate.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CreateLoginScreen extends StatefulWidget {
  const CreateLoginScreen({super.key});

  @override
  State<CreateLoginScreen> createState() => _CreateLoginScreenState();
}

class _CreateLoginScreenState extends State<CreateLoginScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5F2),

      // App Bar
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Navigation Drawer
      drawer: const AppDrawer(),

      // Login Form
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              const Center(
                child: Icon(
                  Icons.notifications_active,
                  color: Colors.indigo,
                  size: 100,
                ),
              ),

              // Email or Username
              const Text(
                'Email or Username',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: _userController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Password
              const Text(
                'Password',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 100),

              // Login Button
              Center(
                child: SizedBox(
                  width: 140,
                  height: 45,
                  child: ElevatedButton(
                    /*
                    onPressed: () {
                      final String user = _userController.text.trim();
                      final String password = _passwordController.text.trim();
                      if (user == "jason" && password == "password") {
                        loginState.login();
                        context.go('/');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Invalid username or password'),
                          ),
                        );
                      }
                    },  */
                    onPressed: () async {
                      try {
                        await FirebaseAuth.instance.signInWithEmailAndPassword(
                          email: _userController.text.trim(),
                          password: _passwordController.text,
                        );
                        // authState updates and the router redirects to '/'
                      } on FirebaseAuthException catch (e) {
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.message ?? 'Login failed')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0066FF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Forgot Password
              Center(
                child: TextButton(
                  onPressed: () {
                    // Add forgot password functionality here.
                  },
                  child: const Text(
                    'Forget Password',
                    style: TextStyle(fontSize: 18, color: Color(0xFF2F5BA8)),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Register Section
              const Center(
                child: Text(
                  "Don't have an account",
                  style: TextStyle(fontSize: 20),
                ),
              ),

              const SizedBox(height: 20),

              // Register Button
              Center(
                child: SizedBox(
                  width: 140,
                  height: 45,
                  child: OutlinedButton(
                    onPressed: () {
                      context.go('/register');
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF2F5BA8)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      'Register',
                      style: TextStyle(
                        color: Color(0xFF2F5BA8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
