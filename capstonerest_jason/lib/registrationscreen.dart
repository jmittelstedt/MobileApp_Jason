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
                  onPressed: () async {
                    // 1. Validate inputs first
                    if (nameController.text.trim().isEmpty ||
                        emailController.text.trim().isEmpty ||
                        passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please fill in all fields')),
                      );
                      return;
                    }

                    if (passwordController.text != confirmPasswordController.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Passwords do not match')),
                      );
                      return;
                    }

                    // 2. Create the user and handle errors properly
                    try {
                      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                        email: emailController.text.trim(),
                        password: passwordController.text, // Don't trim passwords; spaces can be intentional
                      );

                      // Optional: Save the user's display name since you have a nameController
                      await credential.user?.updateDisplayName(nameController.text.trim());

                      if (!mounted) return;
                      
                      // Note: Firebase signs the user in automatically. 
                      // If you still want them to go to '/login', sign them out first:
                      // await FirebaseAuth.instance.signOut();
                      // context.go('/login');
                      
                    } on FirebaseAuthException catch (e) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.message ?? 'Registration failed')),
                      );
                    }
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
