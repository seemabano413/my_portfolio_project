import 'package:flutter/material.dart';

class WelcomeTab extends StatefulWidget {
  const WelcomeTab({super.key});

  @override
  State<WelcomeTab> createState() => _WelcomeTabState();
}

class _WelcomeTabState extends State<WelcomeTab> with SingleTickerProviderStateMixin {
  late final AnimationController _bgCtrl;
  @override
  void initState() {
    super.initState();
    _bgCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorA = isDark ? Colors.indigo.shade900 : const Color(0xFF6C63FF);
    final colorB = isDark ? Colors.black : const Color(0xFFB388EB);

    return AnimatedBuilder(
      animation: _bgCtrl,
      builder: (context, child) {
        final t = _bgCtrl.value;
        final g1 = Color.lerp(colorA, colorB, (t + 0.0) % 1)!;
        final g2 = Color.lerp(colorB, colorA, (t + 0.5) % 1)!;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [g1, g2], begin: Alignment(-1 + t, -1), end: Alignment(1 - t, 1)),
          ),
          child: child,
        );
      },
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 40),
                Text('Seema Bano', style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('BSCS • Aspiring Technologist • Social-impact Developer',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70)),
                const SizedBox(height: 22),
                ElevatedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Use the bottom navigation to open Profile'))),
                  icon: const Icon(Icons.person),
                  label: const Text('View Profile'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Theme.of(context).colorScheme.primary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}






