import 'package:flutter/material.dart';

/// About screen with the student's name, ID and photo (like the Name Card app).
///
/// TODO: put your own details below and your photo at
/// assets/images/profile.jpg
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String studentName = 'Kathayat Dhirendra';
  static const String studentId = '2025991110';
  static const String photoPath = 'assets/images/profile.jpg';

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              CircleAvatar(
                radius: 64,
                backgroundColor: colors.primaryContainer,
                child: ClipOval(
                  child: Image.asset(
                    photoPath,
                    width: 128,
                    height: 128,
                    fit: BoxFit.cover,
                    // Shows an icon until you add your photo.
                    errorBuilder: (context, error, stack) => Icon(
                      Icons.person,
                      size: 72,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                studentName,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text('Student ID: $studentId', style: textTheme.titleMedium),
              const SizedBox(height: 32),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.restaurant_menu, color: colors.primary),
                          const SizedBox(width: 8),
                          Text('MealOra', style: textTheme.titleLarge),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Browse, search and save recipes from TheMealDB.\n'
                        'Final project for Mobile App Design (Flutter), 2026-2.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
