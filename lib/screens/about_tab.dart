import 'package:flutter/material.dart';

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  Widget _timelineCard(
      IconData icon,
      String title,
      String subtitle,
      String grade,
      String year,
      BuildContext ctx) {
    final theme = Theme.of(ctx);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      elevation: 4,
      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
          child: Icon(icon, color: theme.colorScheme.primary),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark ? Colors.white70 : Colors.black87,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Grade: $grade',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  year,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark ? Colors.white60 : Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'About Me',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Hello — I’m Seema Bano, a passionate Computer Science student from Gilgit. '
                'I’m deeply curious about how technology can make life easier and more meaningful for people. '
                'I aim to grow into a developer who not only builds software but also contributes to solving real-world challenges.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: isDark ? Colors.white70 : Colors.black87,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'Education',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),

          _timelineCard(
            Icons.school,
            'DJ High School, Yasin',
            'Matriculation — Built strong academic foundations with focus on mathematics and computer fundamentals.',
            'A+',
            '2018 – 2020',
            context,
          ),
          const SizedBox(height: 8),

          _timelineCard(
            Icons.school_outlined,
            'Public School & College, Jutial (Gilgit)',
            'F.Sc (ICS) — Strengthened logical thinking and programming fundamentals.',
            'A Grade',
            '2020 – 2022',
            context,
          ),
          const SizedBox(height: 8),

          _timelineCard(
            Icons.computer,
            'Karakoram International University, Gilgit',
            'BS Computer Science — Currently pursuing; exploring data structures, programming, and emerging technologies.',
            'Current CGPA: 3.59 / 4.0',
            '2023 – 2027',
            context,
          ),

          const SizedBox(height: 24),
          Text(
            'My Struggle',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'Despite my passion for technology, my academic journey has not been without challenges. '
                    'I faced multiple rejections when applying to universities outside my region, which was a difficult experience both emotionally and mentally. '
                    'Yet, these challenges did not discourage me; instead, they strengthened my determination to grow. '
                    'I am still in the process of finding my place in the world—learning continuously, improving my technical skills, '
                    'and preparing myself for opportunities that align with my goals. Each obstacle has become a lesson, shaping me into a more resilient and focused individual.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: isDark ? Colors.white70 : Colors.black87,
                  height: 1.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'Aim & Vision',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'My long-term vision is to use technology to empower underserved communities. '
                    'I want to create digital solutions that improve education, support mental well-being, and help reduce poverty. '
                    'More than success, I seek purpose — building something that truly matters.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: isDark ? Colors.white70 : Colors.black87,
                  height: 1.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'Hobbies & Interests',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              Chip(label: Text('Coding')),
              Chip(label: Text('Reading')),
              Chip(label: Text('Content Creation')),
              Chip(label: Text('Video Editing')),
              Chip(label: Text('Music')),
              Chip(label: Text('Watching Shows')),
            ],
          ),

          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.primary.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.25),
                  blurRadius: 18,
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  '"Learn fiercely. Build kindly. Leave the world better."',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  '— Seema Bano',
                  style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
        ],
      ),
    );
  }
}












