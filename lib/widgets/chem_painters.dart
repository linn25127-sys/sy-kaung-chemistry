import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Bespoke minimalist vector artwork for Chapters 1-8.
class ChapterArtPainter extends CustomPainter {
  final int chapterId;
  final Color color;

  const ChapterArtPainter({required this.chapterId, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final faint = Paint()
      ..color = color.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final fill = Paint()..color = color;

    switch (chapterId) {
      case 1:
        canvas.drawCircle(Offset(cx - 16, cy), 11, faint);
        canvas.drawCircle(Offset(cx + 16, cy), 13, faint);
        canvas.drawCircle(Offset(cx - 16, cy), 4, fill);
        canvas.drawCircle(Offset(cx + 16, cy), 5, fill);
        break;
      case 2:
        final p = Path()
          ..moveTo(cx - 26, cy + 10)
          ..lineTo(cx - 10, cy + 10)
          ..quadraticBezierTo(cx, cy - 18, cx + 12, cy + 4)
          ..lineTo(cx + 26, cy + 4);
        canvas.drawPath(p, stroke);
        break;
      case 3:
        canvas.drawCircle(Offset(cx - 14, cy + 4), 5.5, stroke);
        canvas.drawCircle(Offset(cx + 14, cy - 4), 5.5, stroke);
        canvas.drawLine(Offset(cx - 6, cy + 2), Offset(cx + 6, cy - 2), stroke);
        canvas.drawCircle(Offset(cx, cy + 12), 3, faint);
        break;
      case 4:
        canvas.drawLine(
          Offset(cx - 18, cy - 5),
          Offset(cx + 18, cy - 5),
          stroke,
        );
        canvas.drawLine(
          Offset(cx + 12, cy - 10),
          Offset(cx + 18, cy - 5),
          stroke,
        );
        canvas.drawLine(
          Offset(cx + 18, cy + 5),
          Offset(cx - 18, cy + 5),
          stroke,
        );
        canvas.drawLine(
          Offset(cx - 12, cy + 10),
          Offset(cx - 18, cy + 5),
          stroke,
        );
        break;
      case 5:
        final flask = Path()
          ..moveTo(cx - 5, cy - 15)
          ..lineTo(cx + 5, cy - 15)
          ..lineTo(cx + 5, cy - 6)
          ..lineTo(cx + 16, cy + 15)
          ..lineTo(cx - 16, cy + 15)
          ..lineTo(cx - 5, cy - 6)
          ..close();
        canvas.drawPath(flask, stroke);
        canvas.drawLine(
          Offset(cx - 10, cy + 7),
          Offset(cx + 10, cy + 7),
          faint,
        );
        break;
      case 6:
        final hex = Path();
        for (int i = 0; i < 6; i++) {
          final a = (i * 60 - 90) * math.pi / 180;
          final pt = Offset(cx + math.cos(a) * 16, cy + math.sin(a) * 16);
          if (i == 0) {
            hex.moveTo(pt.dx, pt.dy);
          } else {
            hex.lineTo(pt.dx, pt.dy);
          }
        }
        hex.close();
        canvas.drawPath(hex, stroke);
        canvas.drawCircle(Offset(cx, cy), 4, fill);
        break;
      case 7:
        final leaf = Path()
          ..moveTo(cx - 14, cy + 12)
          ..quadraticBezierTo(cx - 14, cy - 14, cx + 16, cy - 12)
          ..quadraticBezierTo(cx + 14, cy + 14, cx - 14, cy + 12);
        canvas.drawPath(leaf, stroke);
        canvas.drawLine(
          Offset(cx - 14, cy + 12),
          Offset(cx + 4, cy - 2),
          faint,
        );
        break;
      default:
        final ring = Path();
        for (int i = 0; i < 6; i++) {
          final a = (i * 60 - 90) * math.pi / 180;
          final pt = Offset(cx + math.cos(a) * 15, cy + math.sin(a) * 15);
          if (i == 0) {
            ring.moveTo(pt.dx, pt.dy);
          } else {
            ring.lineTo(pt.dx, pt.dy);
          }
        }
        ring.close();
        canvas.drawPath(ring, stroke);
        canvas.drawCircle(Offset(cx, cy), 6.5, faint);
    }
  }

  @override
  bool shouldRepaint(covariant ChapterArtPainter oldDelegate) {
    return oldDelegate.chapterId != chapterId || oldDelegate.color != color;
  }
}

/// Continuous 4-Scene Ionic Bonding -> 3D Crystal Lattice Movie Painter.
class IonicMoviePainter extends CustomPainter {
  final double progress; // 0.0 .. 1.0

  const IonicMoviePainter({required this.progress});

  double _lerp(double a, double b, double t) => a + (b - a) * t.clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    if (progress < 0.76) {
      final ap = (progress / 0.25).clamp(0.0, 1.0);
      final fl = ((progress - 0.25) / 0.27).clamp(0.0, 1.0);
      final sn = ((progress - 0.52) / 0.20).clamp(0.0, 1.0);

      final gap = _lerp(108, 80, ap) - _lerp(0, 28, sn);
      final naX = cx - gap;
      final clX = cx + gap;
      final spin = progress * 26.0;

      if (sn > 0.1) {
        canvas.drawLine(
          Offset(naX + 28, cy),
          Offset(clX - 34, cy),
          Paint()
            ..color = const Color(0xFF7CA6E8).withValues(alpha: sn * 0.8)
            ..strokeWidth = 2.4,
        );
      }

      // Na shells
      canvas.drawCircle(
        Offset(naX, cy),
        32,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..color = const Color(0xFF7CA6E8).withValues(alpha: 0.30),
      );
      final outerAlpha = (1.0 - fl * 1.4).clamp(0.0, 1.0);
      if (outerAlpha > 0.02) {
        canvas.drawCircle(
          Offset(naX, cy),
          48,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.3
            ..color = const Color(0xFF7CA6E8)
                .withValues(alpha: 0.30 * outerAlpha),
        );
      }
      canvas.drawCircle(
        Offset(naX, cy),
        20,
        Paint()..color = const Color(0xFF7CA6E8),
      );
      _drawLabel(canvas, fl > 0.6 ? 'Na⁺' : 'Na', Offset(naX, cy), 12.5);

      // Cl shell
      canvas.drawCircle(
        Offset(clX, cy),
        42,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = const Color(0xFF58B88E).withValues(alpha: 0.42),
      );
      canvas.drawCircle(
        Offset(clX, cy),
        22,
        Paint()..color = const Color(0xFF58B88E),
      );
      _drawLabel(canvas, fl > 0.85 ? 'Cl⁻' : 'Cl', Offset(clX, cy), 12.5);

      // Orbiting electrons
      for (int i = 0; i < 8; i++) {
        final a = spin + (i * math.pi) / 4;
        canvas.drawCircle(
          Offset(naX + math.cos(a) * 32, cy + math.sin(a) * 32),
          2.6,
          Paint()..color = Colors.white.withValues(alpha: 0.58),
        );
      }
      for (int i = 0; i < 7; i++) {
        final a = -spin * 0.8 + (i * math.pi * 2) / 8;
        canvas.drawCircle(
          Offset(clX + math.cos(a) * 42, cy + math.sin(a) * 42),
          3.0,
          Paint()..color = const Color(0xFF74C69D),
        );
      }

      // Hero Valence Electron flying smoothly across parabolic arc
      double ex;
      double ey;
      if (fl == 0) {
        ex = naX + math.cos(spin * 1.4) * 48;
        ey = cy + math.sin(spin * 1.4) * 48;
      } else if (fl < 1) {
        ex = _lerp(naX + 48, clX - 42, fl);
        ey = cy - math.sin(fl * math.pi) * 52;
      } else {
        final a = -spin * 0.8 + (7 * math.pi * 2) / 8;
        ex = clX + math.cos(a) * 42;
        ey = cy + math.sin(a) * 42;
      }
      canvas.drawCircle(
        Offset(ex, ey),
        9.5,
        Paint()
          ..color = const Color(0xFFE0A458).withValues(alpha: 0.34)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawCircle(
        Offset(ex, ey),
        5.5,
        Paint()..color = const Color(0xFFE0A458),
      );
    } else {
      // Scene 4: 3D NaCl Crystal Lattice Assembly
      final lat = ((progress - 0.76) / 0.16).clamp(0.0, 1.0);
      final sp = _lerp(62, 44, lat);
      final ox = cx - 1.5 * sp;
      final oy = cy - sp;

      final bondPaint = Paint()
        ..color = const Color(0xFF9AA7BA).withValues(alpha: 0.25 * lat)
        ..strokeWidth = 1.5;

      for (int r = 0; r < 3; r++) {
        for (int c = 0; c < 4; c++) {
          final x = ox + c * sp;
          final y = oy + r * sp;
          if (c < 3)
            canvas.drawLine(Offset(x, y), Offset(x + sp, y), bondPaint);
          if (r < 2)
            canvas.drawLine(Offset(x, y), Offset(x, y + sp), bondPaint);
        }
      }
      for (int r = 0; r < 3; r++) {
        for (int c = 0; c < 4; c++) {
          final isNa = (r + c) % 2 == 0;
          final x = ox + c * sp;
          final y = oy + r * sp;
          canvas.drawCircle(
            Offset(x, y),
            isNa ? 12.5 : 15.5,
            Paint()
              ..color =
                  (isNa ? const Color(0xFF7CA6E8) : const Color(0xFF58B88E))
                      .withValues(alpha: lat),
          );
          _drawLabel(canvas, isNa ? 'Na⁺' : 'Cl⁻', Offset(x, y), 9.5);
        }
      }
    }
  }

  void _drawLabel(Canvas canvas, String text, Offset center, double size) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: const Color(0xFF0E131B),
          fontSize: size,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant IonicMoviePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Animated Bohr Atom Shell Painter for Periodic Table Element Detail Sheet.
class BohrAtomPainter extends CustomPainter {
  final List<int> shells;
  final double angle;
  final Color primaryColor;
  final Color valenceColor;

  const BohrAtomPainter({
    required this.shells,
    required this.angle,
    required this.primaryColor,
    required this.valenceColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(c, 7, Paint()..color = primaryColor);

    final shownShells = shells.take(4).toList();
    for (int idx = 0; idx < shownShells.length; idx++) {
      final r = 14.0 + idx * 7.5;
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0
          ..color = const Color(0xFF8391A5).withValues(alpha: 0.45),
      );
      final count = math.min(shownShells[idx], 8);
      final isValence = idx == shownShells.length - 1;
      for (int i = 0; i < count; i++) {
        final a = angle * (idx.isEven ? 1.0 : -0.8) + (i * math.pi * 2) / count;
        canvas.drawCircle(
          Offset(c.dx + math.cos(a) * r, c.dy + math.sin(a) * r),
          2.4,
          Paint()..color = isValence ? valenceColor : primaryColor,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant BohrAtomPainter oldDelegate) =>
      oldDelegate.angle != angle || oldDelegate.shells != shells;
}
