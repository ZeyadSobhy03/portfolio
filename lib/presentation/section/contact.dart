import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/section/hero_card.dart';
import 'package:url_launcher/url_launcher.dart';

class _ContactLink {
  final String label;
  final String url;
  final String value;
  const _ContactLink(this.label, this.url, {required this.value});
}

const _links = [
  _ContactLink(
    'EMAIL',
    'mailto:ziad60189@gmail.com',
    value: 'ziad60189@gmail.com',
  ),
  _ContactLink(
    'LINKEDIN',
    'https://www.linkedin.com/in/zeyadsobhy/',
    value: 'linkedin.com/in/zeyadsobhy',
  ),
  _ContactLink(
    'GITHUB',
    'https://github.com/ZeyadSobhy03',
    value: 'github.com/ZeyadSobhy03',
  ),
];
class Contact extends StatelessWidget {
  const Contact({super.key});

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

            final intro = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      color: _ink,
                      fontSize: wide ? 56 : 40,
                      height: 1.05,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.2,
                    ),
                    children: const [
                      TextSpan(text: 'Let’s build\n'),
                      TextSpan(
                        text: 'something.',
                        style: TextStyle(color: HeroCard.blue),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: const Text(
                    'Have a project or a role in mind? Send me a message '
                        'and I will reply as soon as I can.',
                    style: TextStyle(color: _muted, fontSize: 16, height: 1.6),
                  ),
                ),
              ],
            );

            final links = Column(
              children: [
                for (final l in _links) _LinkRow(link: l),
              ],
            );

            return Padding(
              padding: EdgeInsets.fromLTRB(h, 24, h, 40),
              child: Container(
                padding: EdgeInsets.all(wide ? 48 : 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: HeroCard.line),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: wide
                    ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 5, child: intro),
                    const SizedBox(width: 48),
                    Expanded(flex: 5, child: links),
                  ],
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    intro,
                    const SizedBox(height: 28),
                    links,
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  final _ContactLink link;
  const _LinkRow({required this.link});

  Future<void> _open() async {
    final uri = Uri.parse(link.url);
    if(await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _open,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: HeroCard.line)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    link.label,
                    style: const TextStyle(
                      color: Color(0xFF5F6677),
                      fontSize: 10,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    link.value,
                    style: const TextStyle(
                      color: Color(0xFF1F2430),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.north_east, size: 18, color: HeroCard.blue),
          ],
        ),
      ),
    );
  }
}