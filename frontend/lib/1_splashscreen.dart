import 'package:flutter/material.dart';
import '2_signin.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _fadeOutWavesAnimation;
  late Animation<double> _fadeOutLogoAnimation;

  bool _showWaves = true;

  @override
  void initState() {
    super.initState();

    // Animation controller for the entire splash sequence
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 8000), // Total animation duration
    );

    // Fade in animation for all elements (0-1.5s)
    _fadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.25, curve: Curves.easeIn),
      ),
    );

    // Fade out animation for waves (2.5-3.5s)
    _fadeOutWavesAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 0.7, curve: Curves.easeOut),
      ),
    );

    // Fade out animation for logo (3.5-4s)
    _fadeOutLogoAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.8, 1, curve: Curves.easeOut),
      ),
    );

    // Listen to animation status changes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Navigate to login page when animation completes
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      } else if (_controller.value > 0.7 && _showWaves) {
        // Update state to hide waves after fade out
        setState(() {
          _showWaves = false;
        });
      }
    });

    // Start animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              fit: StackFit.expand,
              children: [
                // Top wave - fades in and out
                if (_showWaves)
                  Positioned(
                    top: -50,
                    left: 0,
                    right: 0,
                    child: Opacity(
                      opacity:
                          _fadeInAnimation.value * _fadeOutWavesAnimation.value,
                      child: Image.asset(
                        'assets/images/topwave.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                // Bottom wave - fades in and out
                if (_showWaves)
                  Positioned(
                    bottom: -30,
                    left: 0,
                    right: 0,
                    child: Opacity(
                      opacity:
                          _fadeInAnimation.value * _fadeOutWavesAnimation.value,
                      child: Image.asset(
                        'assets/images/bottomwave.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                // Harmonia logo and text - fades in and stays longer
                Center(
                  child: Opacity(
                    opacity: _fadeInAnimation.value *
                        (_controller.value < 0.7
                            ? 1.0
                            : _fadeOutLogoAnimation.value),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo
                        SizedBox(
                          width: 223,
                          height: 193,
                          child: Image.asset(
                            'assets/images/harmonialogo_223x193.png',
                            color: const Color(0xFF6C8FAB),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
