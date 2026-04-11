import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const PitayaMenuApp());
}

class PitayaMenuApp extends StatelessWidget {
  const PitayaMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PITAYA',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _PitayaPalette.accent,
          brightness: Brightness.dark,
          surface: _PitayaPalette.surface,
        ),
        scaffoldBackgroundColor: _PitayaPalette.paper,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const PitayaMenuPage(),
    );
  }
}

class PitayaMenuPage extends StatefulWidget {
  const PitayaMenuPage({super.key});

  static const sections = <_MenuSection>[
    _MenuSection(
      title: 'NOUILLES',
      icon: _SectionIconKind.chili,
      items: [
        _MenuItem(
          name: 'Nouilles bœuf',
          price: '1450 DA',
          subtitle: 'Sautées au wok, sauce basilic thaï',
          imagePath: 'assets/images/Nouilles boeuf.png',
        ),
        _MenuItem(
          name: 'Nouilles crevettes',
          price: '1350 DA',
          subtitle: 'Crevettes, légumes croquants et herbes',
          imagePath: 'assets/images/Nouilles crevettes.png',
        ),
        _MenuItem(
          name: 'Nouilles poulet',
          price: '1000 DA',
          subtitle: 'Poulet mariné, gingembre et oignons',
          imagePath: 'assets/images/Nouilles poulet.png',
        ),
      ],
    ),
    _MenuSection(
      title: 'RIZ THAÏ',
      icon: _SectionIconKind.tuktuk,
      items: [
        _MenuItem(
          name: 'Riz bœuf',
          price: '1000 DA',
          subtitle: 'Riz parfumé, bœuf saisi et poivrons',
          imagePath: 'assets/images/Riz bœuf.png',
        ),
        _MenuItem(
          name: 'Riz crevettes',
          price: '950 DA',
          subtitle: 'Riz thaï, crevettes et citron vert',
          imagePath: 'assets/images/Riz crevettes.png',
        ),
        _MenuItem(
          name: 'Riz poulet',
          price: '700 DA',
          subtitle: 'Version street-food douce et généreuse',
          imagePath: 'assets/images/Riz poulet.png',
        ),
      ],
    ),
    _MenuSection(
      title: 'LE SPÉCIAL',
      icon: _SectionIconKind.shrimp,
      items: [
        _MenuItem(
          name: 'Crousty Chicken',
          price: '1450 DA',
          subtitle: 'Poulet croustillant signature, sauce maison',
          imagePath: 'assets/images/Crousty chicken.png',
          isSpecial: true,
        ),
      ],
    ),
  ];

  @override
  State<PitayaMenuPage> createState() => _PitayaMenuPageState();
}

class _PitayaMenuPageState extends State<PitayaMenuPage> with SingleTickerProviderStateMixin {
  late final AnimationController _motionController;

  @override
  void initState() {
    super.initState();
    _motionController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _motionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _motionController,
        builder: (context, child) {
          final motion = Curves.easeInOut.transform(_motionController.value);
          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF050505),
                  Color(0xFF101010),
                  Color(0xFF18110D),
                ],
              ),
            ),
            child: Stack(
              children: [
                _TexturedBackdrop(motion: motion),
                SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 980),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _HeroHeader(motion: motion),
                            const SizedBox(height: 22),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final isWide = constraints.maxWidth >= 860;
                                if (isWide) {
                                  return Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: _SectionCard(
                                              section: PitayaMenuPage.sections[0],
                                              motion: motion,
                                              cardIndex: 0,
                                            ),
                                          ),
                                          const SizedBox(width: 18),
                                          Expanded(
                                            child: _SectionCard(
                                              section: PitayaMenuPage.sections[1],
                                              motion: motion,
                                              cardIndex: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 18),
                                      _SectionCard(
                                        section: PitayaMenuPage.sections[2],
                                        motion: motion,
                                        cardIndex: 2,
                                      ),
                                    ],
                                  );
                                }

                                return Column(
                                  children: [
                                    for (var i = 0; i < PitayaMenuPage.sections.length; i++) ...[
                                      _SectionCard(
                                        section: PitayaMenuPage.sections[i],
                                        motion: motion,
                                        cardIndex: i,
                                      ),
                                      if (i != PitayaMenuPage.sections.length - 1) const SizedBox(height: 18),
                                    ],
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 24),
                            _ClosingSignature(motion: motion),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({required this.motion});

  final double motion;

  @override
  Widget build(BuildContext context) {
    final offset = math.sin(motion * math.pi * 2) * 8;
    final glow = 20 + motion * 18;

    return Column(
      children: [
        Transform.translate(
          offset: Offset(0, offset),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F1E8),
              borderRadius: BorderRadius.circular(36),
              border: Border.all(color: _PitayaPalette.accent.withValues(alpha: 0.42)),
              boxShadow: [
                BoxShadow(
                  color: _PitayaPalette.accent.withValues(alpha: 0.16 + motion * 0.1),
                  blurRadius: glow,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: SizedBox(
              height: 184,
              child: Image.asset(
                'assets/images/pitaya_logo_clean.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 94,
                    width: 94,
                    child: CustomPaint(painter: _WokLogoPainter()),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'SAVEURS THAÏLANDAISES',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: _PitayaPalette.accent,
            fontWeight: FontWeight.w800,
            letterSpacing: 3.4,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Menu thaï moderne · street-food chic · Oran',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: _PitayaPalette.ink.withValues(alpha: 0.84),
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.section,
    required this.motion,
    required this.cardIndex,
  });

  final _MenuSection section;
  final double motion;
  final int cardIndex;

  @override
  Widget build(BuildContext context) {
    final shift = math.sin((motion * math.pi * 2) + cardIndex) * 5;

    return Transform.translate(
      offset: Offset(0, shift),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _PitayaPalette.surface.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: _PitayaPalette.accent.withValues(alpha: 0.26)),
          boxShadow: [
            BoxShadow(
              color: _PitayaPalette.accent.withValues(alpha: 0.08 + motion * 0.06),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _LineArtIcon(kind: section.icon),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    section.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: _PitayaPalette.ink,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.6,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < section.items.length; i++) ...[
              _MenuItemTile(item: section.items[i]),
              if (i != section.items.length - 1) const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}

class _MenuItemTile extends StatelessWidget {
  const _MenuItemTile({required this.item});

  final _MenuItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: item.isSpecial
            ? _PitayaPalette.accentSoft.withValues(alpha: 0.18)
            : _PitayaPalette.surfaceSoft,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: item.isSpecial
              ? _PitayaPalette.accent.withValues(alpha: 0.24)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 84,
              width: 84,
              color: _PitayaPalette.accent.withValues(alpha: 0.14),
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const _FallbackDishArt();
                },
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name.toUpperCase(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: _PitayaPalette.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _PitayaPalette.ink.withValues(alpha: 0.72),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            item.price,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: _PitayaPalette.accent,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
              shadows: [
                Shadow(
                  color: _PitayaPalette.accent.withValues(alpha: 0.3),
                  blurRadius: 12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ClosingSignature extends StatelessWidget {
  const _ClosingSignature({required this.motion});

  final double motion;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: _PitayaPalette.surfaceSoft.withValues(alpha: 0.92),
        border: Border.all(color: _PitayaPalette.accent.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: _PitayaPalette.accent.withValues(alpha: 0.06 + motion * 0.05),
            blurRadius: 18,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Bon appétit !',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: _PitayaPalette.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            height: 26,
            width: 1,
            color: _PitayaPalette.ink.withValues(alpha: 0.16),
          ),
          const SizedBox(width: 12),
          Text(
            'ทานให้อร่อย',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: _PitayaPalette.accentStrong,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _TexturedBackdrop extends StatelessWidget {
  const _TexturedBackdrop({required this.motion});

  final double motion;

  @override
  Widget build(BuildContext context) {
    final drift = math.sin(motion * math.pi * 2) * 18;

    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -60 + drift,
            left: -30,
            child: const _BackdropBlob(size: 220, color: Color(0x22E97922)),
          ),
          Positioned(
            top: 130,
            right: -20 + drift,
            child: const _BackdropBlob(size: 170, color: Color(0x18F4B75E)),
          ),
          Positioned(
            bottom: 110 - drift,
            left: -50,
            child: const _BackdropBlob(size: 240, color: Color(0x14E97922)),
          ),
          Positioned(
            bottom: -20,
            right: 12 - drift,
            child: const _BackdropBlob(size: 170, color: Color(0x14FFF3E4)),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 0.9,
                  colors: [
                    _PitayaPalette.accent.withValues(alpha: 0.06 + motion * 0.03),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackdropBlob extends StatelessWidget {
  const _BackdropBlob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size / 2),
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: size / 2,
            spreadRadius: size / 8,
          ),
        ],
      ),
    );
  }
}

class _FallbackDishArt extends StatelessWidget {
  const _FallbackDishArt();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DishPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _LineArtIcon extends StatelessWidget {
  const _LineArtIcon({required this.kind});

  final _SectionIconKind kind;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      width: 28,
      child: CustomPaint(
        painter: _SectionIconPainter(kind),
      ),
    );
  }
}

class _MenuSection {
  const _MenuSection({
    required this.title,
    required this.icon,
    required this.items,
  });

  final String title;
  final _SectionIconKind icon;
  final List<_MenuItem> items;
}

class _MenuItem {
  const _MenuItem({
    required this.name,
    required this.price,
    required this.subtitle,
    required this.imagePath,
    this.isSpecial = false,
  });

  final String name;
  final String price;
  final String subtitle;
  final String imagePath;
  final bool isSpecial;
}

enum _SectionIconKind { chili, shrimp, tuktuk }

class _PitayaPalette {
  static const ink = Color(0xFFF7F1E8);
  static const accent = Color(0xFFE97922);
  static const accentStrong = Color(0xFFC86114);
  static const accentSoft = Color(0xFFFFE3CC);
  static const paper = Color(0xFF050505);
  static const surface = Color(0xFF121212);
  static const surfaceSoft = Color(0xFF1B1B1B);
}

class _WokLogoPainter extends CustomPainter {
  const _WokLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bowlStroke = Paint()
      ..color = _PitayaPalette.accentStrong
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final detailStroke = Paint()
      ..color = _PitayaPalette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final bowl = Path()
      ..moveTo(size.width * 0.2, size.height * 0.56)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.82,
        size.width * 0.8,
        size.height * 0.56,
      );
    canvas.drawPath(bowl, bowlStroke);

    canvas.drawLine(
      Offset(size.width * 0.66, size.height * 0.56),
      Offset(size.width * 0.85, size.height * 0.35),
      bowlStroke,
    );

    final noodles = Paint()
      ..color = _PitayaPalette.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 4; i++) {
      final dx = size.width * (0.32 + i * 0.11);
      final path = Path()
        ..moveTo(dx, size.height * 0.48)
        ..quadraticBezierTo(
          dx + 3,
          size.height * (0.28 + i * 0.015),
          dx + 10,
          size.height * 0.17,
        );
      canvas.drawPath(path, noodles);
    }

    final shrimp = Path()
      ..moveTo(size.width * 0.28, size.height * 0.36)
      ..quadraticBezierTo(
        size.width * 0.23,
        size.height * 0.25,
        size.width * 0.34,
        size.height * 0.2,
      )
      ..quadraticBezierTo(
        size.width * 0.46,
        size.height * 0.21,
        size.width * 0.45,
        size.height * 0.33,
      );
    canvas.drawPath(shrimp, detailStroke);

    final chili = Path()
      ..moveTo(size.width * 0.62, size.height * 0.3)
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.2,
        size.width * 0.78,
        size.height * 0.28,
      )
      ..quadraticBezierTo(
        size.width * 0.74,
        size.height * 0.39,
        size.width * 0.64,
        size.height * 0.38,
      );
    canvas.drawPath(chili, detailStroke);

    canvas.drawLine(
      Offset(size.width * 0.63, size.height * 0.27),
      Offset(size.width * 0.58, size.height * 0.22),
      detailStroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SectionIconPainter extends CustomPainter {
  const _SectionIconPainter(this.kind);

  final _SectionIconKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _PitayaPalette.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (kind) {
      case _SectionIconKind.chili:
        final path = Path()
          ..moveTo(size.width * 0.2, size.height * 0.7)
          ..quadraticBezierTo(
            size.width * 0.55,
            size.height * 0.15,
            size.width * 0.78,
            size.height * 0.44,
          )
          ..quadraticBezierTo(
            size.width * 0.68,
            size.height * 0.84,
            size.width * 0.28,
            size.height * 0.82,
          );
        canvas.drawPath(path, paint);
        canvas.drawLine(
          Offset(size.width * 0.25, size.height * 0.56),
          Offset(size.width * 0.14, size.height * 0.42),
          paint,
        );
      case _SectionIconKind.shrimp:
        final path = Path()
          ..moveTo(size.width * 0.25, size.height * 0.72)
          ..quadraticBezierTo(
            size.width * 0.08,
            size.height * 0.42,
            size.width * 0.28,
            size.height * 0.2,
          )
          ..quadraticBezierTo(
            size.width * 0.64,
            size.height * 0.1,
            size.width * 0.8,
            size.height * 0.42,
          )
          ..quadraticBezierTo(
            size.width * 0.7,
            size.height * 0.86,
            size.width * 0.4,
            size.height * 0.78,
          );
        canvas.drawPath(path, paint);
        canvas.drawArc(
          Rect.fromCircle(center: Offset(size.width * 0.62, size.height * 0.44), radius: size.width * 0.12),
          math.pi * 0.15,
          math.pi * 1.2,
          false,
          paint,
        );
      case _SectionIconKind.tuktuk:
        final base = Path()
          ..moveTo(size.width * 0.12, size.height * 0.62)
          ..lineTo(size.width * 0.3, size.height * 0.62)
          ..lineTo(size.width * 0.42, size.height * 0.42)
          ..lineTo(size.width * 0.64, size.height * 0.42)
          ..lineTo(size.width * 0.82, size.height * 0.62)
          ..lineTo(size.width * 0.88, size.height * 0.62);
        canvas.drawPath(base, paint);
        canvas.drawLine(
          Offset(size.width * 0.48, size.height * 0.24),
          Offset(size.width * 0.68, size.height * 0.24),
          paint,
        );
        canvas.drawLine(
          Offset(size.width * 0.48, size.height * 0.24),
          Offset(size.width * 0.42, size.height * 0.42),
          paint,
        );
        canvas.drawCircle(
          Offset(size.width * 0.3, size.height * 0.7),
          size.width * 0.1,
          paint,
        );
        canvas.drawCircle(
          Offset(size.width * 0.72, size.height * 0.7),
          size.width * 0.1,
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DishPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final plate = Paint()
      ..color = _PitayaPalette.accent.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;
    final line = Paint()
      ..color = _PitayaPalette.ink.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width * 0.35, plate);
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.58),
        width: size.width * 0.52,
        height: size.height * 0.28,
      ),
      math.pi,
      math.pi,
      false,
      line,
    );

    for (var i = 0; i < 3; i++) {
      final path = Path()
        ..moveTo(size.width * (0.38 + i * 0.08), size.height * 0.48)
        ..quadraticBezierTo(
          size.width * (0.42 + i * 0.08),
          size.height * 0.28,
          size.width * (0.35 + i * 0.08),
          size.height * 0.18,
        );
      canvas.drawPath(path, line);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
