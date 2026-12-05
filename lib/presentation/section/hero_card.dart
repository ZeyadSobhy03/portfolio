
import 'package:material_ui/material_ui.dart';

class HeroCard extends StatelessWidget {
  const HeroCard({super.key});

  static const bg = Color(0xFFFAF9F5);
  static const ink = Color(0xFF1F2430);
  static const blue = Color(0xFF0B7BB5);
  static const sky = Color(0xFF54C5F8);
  static const border = Color(0xFFCFCAC0);
  static const softBorder = Color(0xFFDCD8CC);
  static const line = Color(0xFFE6E3DA);
  static const sand = Color(0xFFF3F1EA);
  static double hPadFor(double w) {
    if (w < 700) return 20;
    if (w < 900) return 32;
    return 48;
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: bg,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, c) {
              final m = _Metrics.of(c.maxWidth);

              final text = _TextSide(m: m);
              const mock = _MockupSide();

              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: m.hPad,
                  vertical: m.vPad,
                ),
                child: m.isWide
                    ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 5, child: text),
                    SizedBox(width: m.gap),
                    const Expanded(
                      flex: 4,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: mock,
                      ),
                    ),
                  ],
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    text,
                    SizedBox(height: m.gap),
                    const Center(child: mock),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

enum _Size { mobile, tablet, desktop }

class _Metrics {
  final _Size size;
  final double hPad, vPad, gap;
  final double titleSize, bodySize, badgeSize, btnVPad;
  final double titleSpacing;

  const _Metrics({
    required this.size,
    required this.hPad,
    required this.vPad,
    required this.gap,
    required this.titleSize,
    required this.bodySize,
    required this.badgeSize,
    required this.btnVPad,
    required this.titleSpacing,
  });

  bool get isMobile => size == _Size.mobile;
  bool get isWide => size == _Size.desktop;

  factory _Metrics.of(double w) {
    if (w < 700) {
      return _Metrics(
        size: _Size.mobile,
        hPad: 20,
        vPad: 40,
        gap: 36,
        // scales with width between 38 and 56
        titleSize: (w * 0.12).clamp(38.0, 56.0),
        bodySize: 16,
        badgeSize: 13,
        btnVPad: 16,
        titleSpacing: -1,
      );
    }
    if (w < 900) {
      return const _Metrics(
        size: _Size.tablet,
        hPad: 32,
        vPad: 56,
        gap: 44,
        titleSize: 68,
        bodySize: 18,
        badgeSize: 14,
        btnVPad: 18,
        titleSpacing: -1.3,
      );
    }
    return _Metrics(
      size: _Size.desktop,
      hPad: 48,
      vPad: 72,
      gap: 48,
      // shrinks a bit on narrower desktops so it never wraps awkwardly
      titleSize: (w * 0.07).clamp(64.0, 84.0),
      bodySize: 20,
      badgeSize: 15,
      btnVPad: 18,
      titleSpacing: -1.5,
    );
  }
}

class _TextSide extends StatelessWidget {
  final _Metrics m;
  const _TextSide({required this.m});

  @override
  Widget build(BuildContext context) {
    final btnPadding = EdgeInsets.symmetric(horizontal: 22, vertical: m.btnVPad);
    const btnText = TextStyle(fontSize: 14, fontWeight: FontWeight.w700);

    final primary = ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: HeroCard.sky,
        foregroundColor: HeroCard.ink,
        elevation: 0,
        padding: btnPadding,
        shape: const StadiumBorder(),
        textStyle: btnText,
      ),
      child: const Text('See my work'),
    );

    final secondary = OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: HeroCard.ink,
        side: const BorderSide(color: HeroCard.border),
        padding: btnPadding,
        shape: const StadiumBorder(),
        textStyle: btnText,
      ),
      child: const Text('Contact me'),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ziyad Sobhy',
                style: TextStyle(
                  color:  Color(0xFF1F2430),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),

            ],
          ),
        ),
        // Badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: m.isMobile ? 14 : 18,
            vertical: m.isMobile ? 7 : 9,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: HeroCard.border),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: HeroCard.sky,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Flutter Developer',
                style: TextStyle(
                  fontSize: m.badgeSize,
                  fontWeight: FontWeight.w600,
                  color: HeroCard.ink,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: m.isMobile ? 20 : 26),

        // Title
        Text.rich(
          TextSpan(
            style: TextStyle(
              fontSize: m.titleSize,
              height: .98,
              fontWeight: FontWeight.w700,
              color: HeroCard.ink,
              letterSpacing: m.titleSpacing,
            ),
            children: const [
              TextSpan(text: 'I build '),
              TextSpan(
                text: 'mobile apps ',
                style: TextStyle(color: HeroCard.blue),
              ),
              TextSpan(text: 'with Flutter and Supabase.'),
            ],
          ),
        ),
        SizedBox(height: m.isMobile ? 20 : 26),

// Description
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            'Recent projects include an HR system with Arabic RTL '
                'and a sales invoicing app.',
            style: TextStyle(
              fontSize: m.bodySize,
              height: 1.6,
              color: HeroCard.ink.withAlpha(166),
            ),
          ),
        ),
        SizedBox(height: m.isMobile ? 28 : 36),

        // Buttons
        if (m.isMobile)
          Row(
            children: [
              Expanded(child: primary),
              const SizedBox(width: 10),
              Expanded(child: secondary),
            ],
          )
        else
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [primary, secondary],
          ),
      ],
    );
  }
}

class _MockupSide extends StatelessWidget {
  const _MockupSide();

  static const double _w = 460;
  static const double _h = 400;

  @override
  Widget build(BuildContext context) {

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _w),
      child: AspectRatio(
        aspectRatio: _w / _h,
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: _w,
            height: _h,
            child: Stack(
              children: [
                _browser(),
                _phone(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bar({double widthFactor = 1, double h = 10, Color? color}) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: Alignment.centerLeft,
      child: Container(
        height: h,
        decoration: BoxDecoration(
          color: color ?? HeroCard.line,
          borderRadius: BorderRadius.circular(h / 2),
        ),
      ),
    );
  }

  Widget _dot() => Container(
    width: 8,
    height: 8,
    margin: const EdgeInsets.only(right: 6),
    decoration: const BoxDecoration(
      color: HeroCard.border,
      shape: BoxShape.circle,
    ),
  );

  Widget _browser() {
    return Positioned(
      left: 0,
      top: 20,
      width: _w * .82,
      height: 280,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: HeroCard.softBorder),
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Container(
              height: 30,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: HeroCard.line)),
              ),
              child: Row(children: [_dot(), _dot(), _dot()]),
            ),
            Expanded(
              child: Row(
                children: [
                  const Expanded(
                    flex: 22,
                    child: ColoredBox(
                      color: HeroCard.sand,
                      child: SizedBox.expand(),
                    ),
                  ),
                  Expanded(
                    flex: 78,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _bar(widthFactor: .4, h: 12, color: HeroCard.sky),
                          const SizedBox(height: 10),
                          _bar(),
                          const SizedBox(height: 10),
                          _bar(),
                          const SizedBox(height: 10),
                          _bar(widthFactor: .7),
                          const SizedBox(height: 10),
                          _bar(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _phone() {
    return Positioned(
      right: 0,
      top: 110,
      width: _w * .34,
      height: 270,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 22),
        decoration: BoxDecoration(
          color: HeroCard.bg,
          border: Border.all(color: HeroCard.border, width: 2),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _bar(widthFactor: .5, color: HeroCard.sky),
            for (int i = 0; i < 3; i++) ...[
              const SizedBox(height: 10),
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: HeroCard.sand,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}