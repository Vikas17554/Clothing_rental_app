import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // 👈 Required for Firebase
import 'firebase_options.dart'; // 👈 Auto-generated file from FlutterFire CLI
import 'splash_screen.dart'; // Your splash screen file

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // 👈 Important!
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clothing Rental',
      home: SplashScreen(), // Start from splash screen
    );
  }
}
