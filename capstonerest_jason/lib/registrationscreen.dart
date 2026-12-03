import 'package:capstonerest_jason/appdrawer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CreateRegistrationScreen extends StatefulWidget {
  const CreateRegistrationScreen({super.key});

  @override
  State<CreateRegistrationScreen> createState() =>
      _CreateRegistrationScreenState();
}

class _CreateRegistrationScreenState extends State<CreateRegistrationScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8E6F2),

      // App Bar
      appBar: AppBar(
        title: const Text('Event Registration'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0D2B52),
        foregroundColor: Colors.white,
      ),

      // Navigation Drawer
      drawer: const AppDrawer(),

      // Registration Form
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.notifications_active,
                color: Colors.indigo,
                size: 100,
              ),
            ),
            // Full Name
            const Text(
              'Full Name',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D2B52),
              ),
            ),

            const SizedBox(height: 10),

            _buildTextField(
              controller: nameController,
              hint: 'Enter your full name',
            ),

            const SizedBox(height: 30),

            // Email Address
            const Text(
              'Email Address',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D2B52),
              ),
            ),

            const SizedBox(height: 10),

            _buildTextField(
              controller: emailController,
              hint: 'Enter your email address',
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 30),

            // Password
            const Text(
              'Password',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D2B52),
              ),
            ),

            const SizedBox(height: 10),

            _buildTextField(
              controller: passwordController,
              hint: 'Enter your password',
              obscureText: true,
            ),

            const Text(
              'Must be at least 6 characters',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey, // Use Colors.red for error messages
              ),
            ),

            const SizedBox(height: 30),

            // Number of Tickets
            const Text(
              'Confirm Password',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D2B52),
              ),
            ),

            const SizedBox(height: 10),

            _buildTextField(
              controller: confirmPasswordController,
              hint: 'Confirm your password',
              obscureText: true,
            ),

            const Text(
              'Must be at least 6 characters',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey, // Use Colors.red for error messages
              ),
            ),

            const SizedBox(height: 50),

            // Register Button
            Center(
              child: SizedBox(
                width: 180,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    // Registration functionality goes here.
                    if (nameController.text.isEmpty ||
                        emailController.text.isEmpty ||
                        passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill in all fields'),
                        ),
                      );
                      return;
                    }
                    if (passwordController.text !=
                        confirmPasswordController.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Passwords do not match')),
                      );
                      return;
                    }
                    debugPrint('Register button pressed');
                    var email = emailController.text.trim();
                    var pw = passwordController.text.trim();
                    debugPrint('Email: $email, Password: $pw');
                    FirebaseAuth.instance.createUserWithEmailAndPassword(
                      email: emailController.text.trim(),
                      password: passwordController.text
                          .trim(), // Firebase requires at least 6 characters
                    );
                    context.go('/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D2B52),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Register',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Reusable Text Field
  Widget _buildTextField({
    TextEditingController? controller,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
