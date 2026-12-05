import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/section/about_me.dart';
import 'package:portfolio/presentation/section/contact.dart';
import 'package:portfolio/presentation/section/education.dart';
import 'package:portfolio/presentation/section/hero_card.dart';
import 'package:portfolio/presentation/section/selected_work.dart';
import 'package:portfolio/presentation/section/what_i_do.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  static const _bg = Color(0xFFFAF9F5);
  static const _ink = Color(0xFF1F2430);
  static const _muted = Color(0xFF5F6677);

  static const _skills = [
    'Flutter',
    'Dart',
    'Firebase',
    'Supabase',
    'REST API',
    'Git',
    'GitHub',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const HeroCard(),
              _Section(
                bottom: 40,
                child: Wrap(
                  spacing: 24,
                  runSpacing: 12,
                  children: [
                    for (final skill in _skills)
                      Text(
                        skill,
                        style: const TextStyle(
                          color: _muted,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),
              SelectedWork(),
              const SizedBox(height: 20,),
              WhatIDo(),
              const SizedBox(height: 20),
              Education(),
              const SizedBox(height: 20),
              AboutMe(),
              const SizedBox(height: 40),
              Contact()
            ],
          ),
        ),
      ),
    );
  }
}


class _Section extends StatelessWidget {
  final Widget child;
  final double top;
  final double bottom;

  const _Section({
    required this.child,
    this.top = 0,
    this.bottom = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: LayoutBuilder(
          builder: (context, c) {
            final h = HeroCard.hPadFor(c.maxWidth);
            return Padding(
              padding: EdgeInsets.fromLTRB(h, top, h, bottom),
              child: child,
            );
          },
        ),
      ),
    );
  }
}