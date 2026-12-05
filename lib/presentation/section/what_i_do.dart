// lib/presentation/section/what_i_do.dart
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/section/hero_card.dart';

class _Skill {
  final String label;
  final String text;

  const _Skill(this.label, this.text);
}

const _skills = [
  _Skill(
    'FLUTTER & DART',
    'Building cross-platform applications using Flutter and Dart. '
        'Strong understanding of OOP, asynchronous programming, '
        'null safety, widgets and reusable components.',
  ),

  _Skill(
    'ARCHITECTURE & CODE QUALITY',
    'Feature-first Clean Architecture, separation of concerns, '
        'dependency injection using GetIt and Injectable, '
        'and writing maintainable, reusable code.',
  ),

  _Skill(
    'STATE MANAGEMENT',
    'Managing application state using BLoC and Cubit. '
        'Handling loading, success, error and empty states '
        'with predictable and maintainable logic.',
  ),

  _Skill(
    'API INTEGRATION',
    'Integrating RESTful APIs using Dio, handling HTTP requests, '
        'JSON serialization, error handling, authentication '
        'and asynchronous operations.',
  ),

  _Skill(
    'BACKEND & DATABASE',
    'Working with Supabase, PostgreSQL and Firebase. '
        'Implementing authentication, database operations, '
        'real-time features and backend integration.',
  ),

  _Skill(
    'DATABASE & SECURITY',
    'Working with Row Level Security (RLS), PostgreSQL Functions, '
        'Triggers and Supabase Edge Functions to implement '
        'secure database operations and business logic.',
  ),

  _Skill(
    'RESPONSIVE UI & LOCALIZATION',
    'Building responsive interfaces for web and mobile, '
        'Arabic RTL support, localization, reusable widgets '
        'and adaptive layouts.',
  ),

  _Skill(
    'INTEGRATIONS & UTILITIES',
    'Firebase Cloud Messaging (FCM), Hive local storage, '
        'Excel and PDF import/export, Git and GitHub '
        'for version control and project collaboration.',
  ),
];

class WhatIDo extends StatelessWidget {
  const WhatIDo({super.key});

  static const _ink = Color(0xFF1F2430);
  static const _muted = Color(0xFF5F6677);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: LayoutBuilder(
          builder: (context, c) {
            final h = HeroCard.hPadFor(c.maxWidth);
            final inner = c.maxWidth - h * 2;
            final columns = c.maxWidth >= 900
                ? 3
                : c.maxWidth >= 600
                ? 2
                : 1;
            const gap = 16.0;
            final cardWidth = (inner - gap * (columns - 1)) / columns;

            return Padding(
              padding: EdgeInsets.fromLTRB(h, 56, h, 56),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'What I do with Flutter',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The parts of a Flutter app I care about most.',
                    style: TextStyle(color: _muted, fontSize: 15),
                  ),
                  const SizedBox(height: 28),
                  Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final skill in _skills)
                        SizedBox(
                          width: cardWidth,
                          child: _InfoCard(skill: skill),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final _Skill skill;

  const _InfoCard({required this.skill});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: HeroCard.line),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            skill.label,
            style: const TextStyle(
              color: HeroCard.blue,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            skill.text,
            style: const TextStyle(
              color: Color(0xFF5F6677),
              fontSize: 14,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}
