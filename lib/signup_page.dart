import 'package:flutter/material.dart';
import 'dart:ui'; // Needed for ImageFilter.blur
import 'login_page.dart';
import 'Homepage.dart'; // Import Homepage.dart

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscurePassword1 = true;
  bool _obscurePassword2 = true;

  String? _emailError;
  String? _passwordError;

  bool _isEmailValid(String email) {
    return email.trim().endsWith('@gmail.com');
  }

  void _validateInputs() {
    setState(() {
      _emailError =
          _isEmailValid(_emailController.text) ? null : 'Enter a valid email';
      _passwordError =
          _passwordController.text == _confirmPasswordController.text
              ? null
              : 'Passwords do not match';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/signup_bg.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(color: Colors.black.withOpacity(0)),
            ),
          ),
          Container(
            color: const Color.fromARGB(255, 147, 142, 142).withOpacity(0.65),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sign up',
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                _buildTextField(label: 'Enter your Name'),
                const SizedBox(height: 30),
                _buildTextField(
                  label: 'Email',
                  controller: _emailController,
                  errorText: _emailError,
                  onChanged: (_) => _validateInputs(),
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  label: 'Create a password',
                  isPassword: true,
                  obscureText: _obscurePassword1,
                  controller: _passwordController,
                  toggleVisibility: () {
                    setState(() {
                      _obscurePassword1 = !_obscurePassword1;
                    });
                    _validateInputs();
                  },
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  label: 'Confirm password',
                  isPassword: true,
                  obscureText: _obscurePassword2,
                  controller: _confirmPasswordController,
                  errorText: _passwordError,
                  toggleVisibility: () {
                    setState(() {
                      _obscurePassword2 = !_obscurePassword2;
                    });
                    _validateInputs();
                  },
                  onChanged: (_) => _validateInputs(),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _validateInputs();
                      if (_emailError == null && _passwordError == null) {
                        // Assuming signup is successful, navigate to Homepage
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Homepage()),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Sign up'),
                  ),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text("Or Register with"),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildSocialButton(
                      'Facebook',
                      Icons.facebook,
                      Colors.blue,
                      iconSize: 30.0,
                    ),
                    _buildSocialButton(
                      'Google',
                      Icons.g_mobiledata,
                      Colors.red,
                      iconSize: 30.0,
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Already have an account? Login",
                      style: TextStyle(
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    bool isPassword = false,
    bool obscureText = false,
    TextEditingController? controller,
    String? errorText,
    VoidCallback? toggleVisibility,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        errorText: errorText,
        suffixIcon:
            isPassword
                ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: toggleVisibility,
                )
                : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildSocialButton(
    String label,
    IconData icon,
    Color color, {
    double iconSize = 24.0,
  }) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white, size: iconSize),
      label: const Text(''),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(16),
      ),
    );
  }
}
