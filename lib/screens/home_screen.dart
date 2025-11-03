import 'package:flutter/material.dart';
import 'welcome_tab.dart';
import 'profile_tab.dart';
import 'about_tab.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  const HomeScreen({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 1;
  final PageController _pageController = PageController(initialPage: 1);

  void _goTo(int i) {
    setState(() => _index = i);
    _pageController.animateToPage(i, duration: const Duration(milliseconds: 420), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: const Text('Seema Bano'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(widget.themeMode == ThemeMode.dark ? Icons.wb_sunny : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        children: const [
          WelcomeTab(),
          ProfileTab(),
          AboutTab(),
        ],
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.9),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: accent.withOpacity(0.12), blurRadius: 20, offset: const Offset(0,8))],
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _goTo,
          height: 64,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Welcome'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
            NavigationDestination(icon: Icon(Icons.info_outline), label: 'About'),
          ],
        ),
      ),
    );
  }
}








