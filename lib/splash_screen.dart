import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'welcome_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset("assets/splash.mp4")
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });

    _controller.addListener(() {
      // Check if video has finished playing
      if (_controller.value.position >= _controller.value.duration && mounted) {
        _startFadeOut();
      }
    });

    // Set fade duration to 60 milliseconds
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10), // Short fade time (60ms)
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(_fadeController);
  }

  void _startFadeOut() {
    // Start the fade-out animation and transition immediately
    _fadeController.forward().then((_) {
      // Reduce the time of the white screen by transitioning with no delay
      Future.delayed(const Duration(milliseconds: 10), () {
        // Navigate to the next screen immediately after fade-out completes
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: Duration.zero, // No transition delay
            pageBuilder: (_, __, ___) => const WelcomePage(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _controller.value.isInitialized
          ? FadeTransition(
              opacity: _fadeAnimation,
              child: SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover, // Stretch the video to fill the screen
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                ),
              ),
            )
          : const Center(child: CircularProgressIndicator()), // Show loading indicator until the video is ready
    );
  }
}
