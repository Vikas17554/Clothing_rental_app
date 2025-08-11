import 'package:flutter/material.dart';
import 'Homepage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  String? _emailError;

  bool _isEmailValid(String email) {
    return email.trim().endsWith('@gmail.com') ||
        email.trim().endsWith('@sakec.ac.in');
  }

  void _validateEmail() {
    final email = _emailController.text;
    if (!_isEmailValid(email)) {
      setState(() {
        _emailError = 'Enter valid Email';
      });
    } else {
      setState(() {
        _emailError = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/login.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset:
            true, // ✅ Prevents overflow when keyboard opens
        body: SafeArea(
          // ✅ Ensures content fits inside visible screen
          child: SingleChildScrollView(
            // ✅ Makes the content scrollable to prevent pixel overflow
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 100,
                ), // Lowered the "Welcome Back" text position
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 140,
                    ), // 👈 Adjust this value for exact downward shift
                    child: const Text(
                      'Welcome Back',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.bold, // Bold text
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Column(
                    children: [
                      // Email Field
                      SizedBox(height: 25),
                      SizedBox(
                        height: 75,
                        child: TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            hintText: 'Email',
                            errorText: _emailError,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onChanged: (_) => _validateEmail(),
                        ),
                      ),
                      const SizedBox(height: 7),

                      // Password Field + Login Row
                      Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: 'Password',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 105,
                              ), // Adds left & right padding
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      _validateEmail(); // optional: re-check email
                                      if (_emailError == null) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => Homepage(),
                                          ),
                                        );
                                      }
                                      print('Login tapped');
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30,
                                        vertical: 15,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(255, 27, 28, 27), // Background color of button
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text(
                                        'Login',
                                        style: TextStyle(
                                          color: Colors.white, // Text color
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
