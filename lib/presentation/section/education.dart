import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/section/hero_card.dart';

class _EduItem {
  final String period;
  final String title;
  final String place;
  const _EduItem({
    required this.period,
    required this.title,
    required this.place,
  });
}

const _items = [
  _EduItem(
    period: '2022 - 2026',
    title: 'Bachelor’s degree in Computer Science',
    place: 'Menofia / Computer and Information Technology',
  ),


];

class Education extends StatelessWidget {
  const Education({super.key});

  static const _ink = Color(0xFF1F2430);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: LayoutBuilder(
          builder: (context, c) {
            final h = HeroCard.hPadFor(c.maxWidth);
            final wide = c.maxWidth >= 700;

            return Padding(
              padding: EdgeInsets.fromLTRB(h, 56, h, 56),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Education',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Divider(height: 1, color: HeroCard.line),
                  for (final item in _items) ...[
                    _EduRow(item: item, wide: wide),
                    const Divider(height: 1, color: HeroCard.line),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _EduRow extends StatelessWidget {
  final _EduItem item;
  final bool wide;
  const _EduRow({required this.item, required this.wide});

  @override
  Widget build(BuildContext context) {
    final period = Text(
      item.period,
      style: const TextStyle(
        color: HeroCard.blue,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: const TextStyle(
            color: Color(0xFF1F2430),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          item.place,
          style: const TextStyle(color: Color(0xFF5F6677), fontSize: 13),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: wide
          ? Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 220, child: period),
          Expanded(child: details),
        ],
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [period, const SizedBox(height: 10), details],
      ),
    );
  }
}