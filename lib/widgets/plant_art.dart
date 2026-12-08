import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/product.dart';

class PlantArt extends StatelessWidget {
  const PlantArt({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '${product.name} bitki illüstrasyonu',
    image: true,
    child: ColoredBox(
      color: Color(product.color),
      child: CustomPaint(
        painter: _PlantPainter(product.shape),
        size: Size.infinite,
      ),
    ),
  );
}

class _PlantPainter extends CustomPainter {
  const _PlantPainter(this.shape);
  final int shape;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 220, size.height / 230);
    canvas.translate(size.width / 2, size.height / 2 + 6 * scale);
    canvas.scale(scale);
    final paint = Paint()..isAntiAlias = true;
    canvas.drawOval(
      const Rect.fromLTWH(-56, 76, 112, 13),
      paint..color = const Color(0x150E2D1A),
    );
    if (shape == 1) {
      for (var i = 0; i < 7; i++) {
        final x = (i - 3) * 11.0;
        final top = -90.0 + (i.isEven ? 12 : -8);
        final leaf = Path()
          ..moveTo(x * .4, 29)
          ..quadraticBezierTo(x - 22, -18, x, top)
          ..quadraticBezierTo(x + 18, -22, x * .4 + 7, 29)
          ..close();
        canvas.drawPath(
          leaf,
          paint
            ..color = i.isEven
                ? const Color(0xFF335F44)
                : const Color(0xFF688551),
        );
        canvas.drawLine(
          Offset(x * .4 + 3, 25),
          Offset(x, top + 12),
          paint
            ..color = const Color(0xFFB7BE78)
            ..strokeWidth = 2,
        );
      }
    } else if (shape == 3) {
      for (var ring = 0; ring < 3; ring++) {
        final count = 9 - ring * 2;
        for (var i = 0; i < count; i++) {
          canvas.save();
          canvas.translate(0, -5);
          canvas.rotate(i * math.pi * 2 / count + ring * .3);
          final length = 73.0 - ring * 18;
          final leaf = Path()
            ..moveTo(0, 10)
            ..quadraticBezierTo(-30 + ring * 5, -length * .55, 0, -length)
            ..quadraticBezierTo(30 - ring * 5, -length * .55, 0, 10)
            ..close();
          canvas.drawPath(
            leaf,
            paint
              ..color = [
                const Color(0xFF547762),
                const Color(0xFF779885),
                const Color(0xFF9EB7A3),
              ][ring],
          );
          canvas.restore();
        }
      }
    } else {
      canvas.drawLine(
        const Offset(0, 32),
        const Offset(0, -93),
        paint
          ..color = const Color(0xFF4F6B3D)
          ..strokeWidth = 4,
      );
      for (var i = 0; i < 6; i++) {
        final side = i.isEven ? -1.0 : 1.0;
        final y = 10.0 - i * 17;
        canvas.save();
        canvas.translate(0, y);
        canvas.rotate(side * .65);
        final leaf = Path()
          ..moveTo(0, 0)
          ..cubicTo(side * 18, -47, side * 55, -51, side * 56, -39)
          ..cubicTo(side * 66, -7, side * 25, 12, 0, 0)
          ..close();
        canvas.drawPath(
          leaf,
          paint
            ..color = i.isEven
                ? const Color(0xFF2F6145)
                : const Color(0xFF54845D),
        );
        canvas.drawLine(
          Offset.zero,
          Offset(side * 48, -32),
          paint
            ..color = const Color(0x668EB385)
            ..strokeWidth = 1.3,
        );
        if (shape == 0) {
          for (var j = 1; j < 4; j++) {
            canvas.drawLine(
              Offset(side * (14 + j * 9), -8 - j * 4),
              Offset(side * (22 + j * 9), -24 - j * 3),
              paint
                ..color = const Color(0x4461A274)
                ..strokeWidth = 3,
            );
          }
        }
        canvas.restore();
      }
    }
    final pot = Path()
      ..moveTo(-44, 28)
      ..lineTo(44, 28)
      ..lineTo(33, 77)
      ..quadraticBezierTo(0, 87, -33, 77)
      ..close();
    canvas.drawPath(
      pot,
      paint
        ..shader = const LinearGradient(
          colors: [Color(0xFFD4AB88), Color(0xFFB88761)],
        ).createShader(const Rect.fromLTWH(-44, 28, 88, 55)),
    );
    paint.shader = null;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-47, 23, 94, 12),
        const Radius.circular(4),
      ),
      paint..color = const Color(0xFFD9B594),
    );
  }

  @override
  bool shouldRepaint(_PlantPainter oldDelegate) => oldDelegate.shape != shape;
}
