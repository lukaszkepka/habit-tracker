import 'package:flutter/material.dart';

import '../../core/domain/app_language.dart';
import '../theme/app_tokens.dart';

/// Small 3:2 flag of a language. Drawn, because flag emojis are not displayed
/// on Windows. Decorative: always display the name of the language next to it.
class LanguageFlag extends StatelessWidget {
  const LanguageFlag(this.language, {super.key});

  static const Size size = Size(24, 16);
  static const double _radius = 3;

  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_radius);
    return Container(
      width: size.width,
      height: size.height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: radius),
      // Keeps the white parts visible on a light background.
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: AppSpacing.xxs / 2,
        ),
      ),
      child: CustomPaint(
        painter: switch (language) {
          AppLanguage.en => const _UnitedKingdomPainter(),
          AppLanguage.pl => const _PolandPainter(),
        },
      ),
    );
  }
}

class _PolandPainter extends CustomPainter {
  const _PolandPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final half = size.height / 2;
    canvas
      ..drawRect(Offset.zero & size, Paint()..color = const Color(0xFFFFFFFF))
      ..drawRect(
        Rect.fromLTWH(0, half, size.width, half),
        Paint()..color = const Color(0xFFDC143C),
      );
  }

  @override
  bool shouldRepaint(_PolandPainter oldDelegate) => false;
}

class _UnitedKingdomPainter extends CustomPainter {
  const _UnitedKingdomPainter();

  static const _blue = Color(0xFF012169);
  static const _white = Color(0xFFFFFFFF);
  static const _red = Color(0xFFC8102E);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    void diagonals(Color color, double width) {
      final paint = Paint()
        ..color = color
        ..strokeWidth = width;
      canvas
        ..drawLine(Offset.zero, Offset(w, h), paint)
        ..drawLine(Offset(w, 0), Offset(0, h), paint);
    }

    void cross(Color color, double width) {
      final paint = Paint()
        ..color = color
        ..strokeWidth = width;
      canvas
        ..drawLine(Offset(cx, 0), Offset(cx, h), paint)
        ..drawLine(Offset(0, cy), Offset(w, cy), paint);
    }

    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawRect(Offset.zero & size, Paint()..color = _blue);
    diagonals(_white, h * 0.2);

    // The red diagonals fill only one side of the white ones.
    canvas
      ..save()
      ..clipPath(
        Path()
          ..addPolygon([Offset(cx, cy), Offset(w, cy), Offset(w, h)], true)
          ..addPolygon([Offset(cx, cy), Offset(cx, h), Offset(0, h)], true)
          ..addPolygon([Offset(cx, cy), Offset(0, cy), Offset.zero], true)
          ..addPolygon([Offset(cx, cy), Offset(cx, 0), Offset(w, 0)], true),
      );
    diagonals(_red, h * 0.4 / 3);
    canvas.restore();

    cross(_white, h / 3);
    cross(_red, h / 5);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_UnitedKingdomPainter oldDelegate) => false;
}
