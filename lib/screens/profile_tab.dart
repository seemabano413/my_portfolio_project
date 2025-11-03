import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/info_card.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> with SingleTickerProviderStateMixin {
  final avatarUrl = 'https://cdn-icons-png.flaticon.com/512/4140/4140047.png'; // 👩‍💻 female avatar
  final skills = ['C++', 'HTML', 'CSS', 'Bootstrap', 'AI', 'GitHub', 'SQL', 'Project Mgmt'];
  late final AnimationController _chipCtrl;

  @override
  void initState() {
    super.initState();
    _chipCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..forward();
  }

  @override
  void dispose() {
    _chipCtrl.dispose();
    super.dispose();
  }

  Future<void> _launch(String uri) async {
    final u = Uri.parse(uri);
    if (!await launchUrl(u)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open link')));
    }
  }

  Widget _elevatorPitch(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Card(
      color: isDark ? Colors.grey.shade900 : Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          "I’m Seema Bano, a passionate Computer Science student from Gilgit, driven by curiosity and a desire to create a meaningful impact through technology. "
              "Though I haven’t built any major projects yet, I’m continuously sharpening my skills, building confidence, and preparing for the opportunities ahead. "
              "I believe that every challenge is a lesson, and every setback is a step toward growth — and that mindset keeps me moving forward with focus and faith.",
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isDark ? Colors.white.withOpacity(0.9) : Colors.black87,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth > 900;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: wide ? 1100 : double.infinity),
              child: Column(
                children: [
                  // Header row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar column
                      Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withOpacity(0.3),
                                  blurRadius: 30,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 70,
                              backgroundImage: NetworkImage(avatarUrl),
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Seema Bano',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          Text(
                            'BSCS • Aspiring Innovator',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 18),
                      // Info column
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _elevatorPitch(context),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: InfoCard(
                                    title: 'Email',
                                    value: 'banoseema413@gmail.com',
                                    onTap: () => _launch('mailto:banoseema413@gmail.com'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: InfoCard(
                                    title: 'Phone',
                                    value: '+92 355 4503477',
                                    onTap: () => _launch('tel:+923554503477'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: InfoCard(
                                    title: 'GitHub',
                                    value: 'github.com/seemabano413',
                                    onTap: () => _launch('https://github.com/seemabano413'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Skills Section
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Skills',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  AnimatedBuilder(
                    animation: _chipCtrl,
                    builder: (ctx, child) {
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: skills.asMap().entries.map((e) {
                          final i = e.key;
                          final s = e.value;
                          final shift = (1 - _chipCtrl.value) * (20 + i * 6);
                          return Transform.translate(
                            offset: Offset(0, shift),
                            child: Opacity(
                              opacity: _chipCtrl.value,
                              child: Chip(
                                label: Text(
                                  s,
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                backgroundColor: isDark
                                    ? Colors.white.withOpacity(0.1)
                                    : theme.colorScheme.primary.withOpacity(0.1),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}






