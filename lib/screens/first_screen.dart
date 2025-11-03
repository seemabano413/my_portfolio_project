import 'package:flutter/material.dart';
import 'home_screen.dart';

class FirstScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  const FirstScreen({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void enterHome() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, __, ___) => HomeScreen(onToggleTheme: widget.onToggleTheme, themeMode: widget.themeMode),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == ThemeMode.dark || (widget.themeMode == ThemeMode.system && Theme.of(context).brightness == Brightness.dark);
    final colorA = isDark ? Colors.indigo.shade900 : const Color(0xFF6C63FF);
    final colorB = isDark ? Colors.black : const Color(0xFFB388EB);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final g1 = Color.lerp(colorA, colorB, (t + 0.0) % 1)!;
        final g2 = Color.lerp(colorB, colorA, (t + 0.5) % 1)!;
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [g1, g2], begin: Alignment(-1 + t, -1), end: Alignment(1 - t, 1)),
            ),
            child: child,
          ),
        );
      },
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const CircleAvatar(
                radius: 68,
                backgroundImage: NetworkImage('https://cdn-icons-png.flaticon.com/512/4140/4140047.png'),
              ),
              const SizedBox(height: 18),
              Text('Seema Bano', style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('BSCS • Aspiring Technologist • Social-impact Developer',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70)),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: enterHome,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Theme.of(context).colorScheme.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Enter Profile'),
              ),
              const Spacer(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}


