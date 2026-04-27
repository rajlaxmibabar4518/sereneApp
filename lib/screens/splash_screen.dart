import 'dart:async';

import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import 'main_shell.dart';
import '../utils/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  late AnimationController _logoCtrl;
  late AnimationController _contentCtrl;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<Offset> _contentSlide;
  late Animation<double> _contentFade;

  int _dotIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _contentCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut),
    );

    _logoFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _logoCtrl, curve: const Interval(0, 0.5)),
    );

    _contentSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _contentCtrl, curve: Curves.easeOut),
    );

    _contentFade = Tween<double>(begin: 0, end: 1).animate(_contentCtrl);

    _logoCtrl.forward();

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _contentCtrl.forward();
    });

    _timer = Timer.periodic(const Duration(milliseconds: 1200), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() => _dotIndex = (_dotIndex + 1) % 3);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _logoCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  // 🔥 GOOGLE LOGIN
  Future<void> _loginWithGoogle() async {
    try {
      final user = await AuthService.signInWithGoogle();

      if (user != null && mounted) {
        _goToApp();
      }
    } catch (e) {
      print("Google login error: $e");
    }
  }

  // 🔥 ANONYMOUS LOGIN (FIXED)
  Future<void> _loginAnonymous() async {
    try {
      final user = await AuthService.signInAnonymously();

      print("Anonymous user: $user"); // debug

      if (user != null && mounted) {
        _goToApp();
      }
    } catch (e) {
      print("Anonymous login error: $e");
    }
  }

  void _goToApp() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFDEEF1),
              Color(0xFFF0EDF8),
              Color(0xFFEAF3EE),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                AnimatedBuilder(
                  animation: _logoCtrl,
                  builder: (_, __) => FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: AppTheme.cardShadow,
                        ),
                        child: const Center(
                          child: Text('🌸', style: TextStyle(fontSize: 48)),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                FadeTransition(
                  opacity: _contentFade,
                  child: SlideTransition(
                    position: _contentSlide,
                    child: Column(
                      children: [
                        Text(
                          'Serene',
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Your personal wellness sanctuary\ncrafted for women, by care',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                FadeTransition(
                  opacity: _contentFade,
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _loginWithGoogle,
                          child: const Text('Continue with Google'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: _loginAnonymous,
                          child: const Text('Continue Anonymously'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text('🔒 Your data is private & encrypted'),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}