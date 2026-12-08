import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/section/hero_card.dart';
class _Fact {
  final String label;
  final String value;

  const _Fact(this.label, this.value);
}

const _facts = [
  _Fact('LOCATION', 'Sadat City, Menoufia, Egypt'),
  _Fact('FOCUS', 'Flutter Web & Mobile'),
  _Fact('BACKEND', 'Supabase, Firebase & PostgreSQL'),
  _Fact('STATE MANAGEMENT', 'Bloc, Cubit & Provider'),
  _Fact('ARCHITECTURE', 'Clean Architecture'),
  _Fact('LANGUAGES', 'Arabic & English'),
];

class AboutMe extends StatelessWidget {
  const AboutMe({super.key});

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
            final wide = c.maxWidth >= 900;

            final photo = const _PhotoFrame();

            final info = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'About me',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  "I'm a Flutter developer who builds web and mobile apps "
                      "with clean, maintainable code. My projects include an HR "
                      "management system, a sales invoicing app and a bilingual "
                      "blood donation app.",
                  style: TextStyle(color: _muted, fontSize: 15, height: 1.6),
                ),

                const SizedBox(height: 16),

                const Text(
                  "I enjoy the parts behind the screen: software architecture, "
                      "database rules and backend integration. I'm looking for a "
                      "Flutter developer role where I can keep growing and build "
                      "products people rely on.",
                  style: TextStyle(color: _muted, fontSize: 15, height: 1.6),
                ),

                const SizedBox(height: 24),

                const Divider(
                  height: 1,
                  color: HeroCard.line,
                ),

                const SizedBox(height: 16),

                _FactsGrid(columns: wide ? 3 : 2),
              ],
            );

            return Padding(
              padding: EdgeInsets.fromLTRB(h, 56, h, 56),
              child: wide
                  ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 240,
                    child: photo,
                  ),
                  const SizedBox(width: 48),
                  Expanded(child: info),
                ],
              )
                  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: SizedBox(
                      width: 240,
                      child: photo,
                    ),
                  ),
                  const SizedBox(height: 36),
                  info,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PhotoFrame extends StatelessWidget {
  const _PhotoFrame();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 240 / 290,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          'assets/images/photo.jpg',
          fit: BoxFit.cover,
          semanticLabel: 'My profile photo',
        ),
      ),
    );
  }
}

class _FactsGrid extends StatelessWidget {
  final int columns;

  const _FactsGrid({required this.columns});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        const gap = 24.0;

        final w = (c.maxWidth - gap * (columns - 1)) / columns;

        return Wrap(
          spacing: gap,
          runSpacing: 18,
          children: [
            for (final f in _facts)
              SizedBox(
                width: w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      f.label,
                      style: const TextStyle(
                        color: Color(0xFF5F6677),
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      f.value,
                      style: const TextStyle(
                        color: Color(0xFF1F2430),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}