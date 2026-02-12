import 'package:flutter/material.dart';

import '../../../../src/app/theme/app_colors.dart';
import '../../state/love_timeline.dart';

class LoveScenePainter extends CustomPainter {
  LoveScenePainter({
    required this.progress,
    required this.started,
  });

  final double progress;
  final bool started;

  @override
  void paint(Canvas canvas, Size size) {
    if (!started) {
      return;
    }

    double groundT = LoveTimeline.segment(
      progress,
      LoveTimeline.groundStart,
      LoveTimeline.groundEnd,
    );

    double grassT = LoveTimeline.segment(
      progress,
      LoveTimeline.grassStart,
      LoveTimeline.grassEnd,
    );

    double alignT = LoveTimeline.segment(
      progress,
      LoveTimeline.alignRightStart,
      LoveTimeline.alignRightEnd,
    );

    double charsT = LoveTimeline.segment(
      progress,
      LoveTimeline.charsInStart,
      LoveTimeline.charsInEnd,
    );

    // Suelo (línea)
    double groundY = size.height * 0.86;
    Paint groundPaint = Paint()
      ..color = AppColors.ink
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    double x2 = size.width * groundT;
    canvas.drawLine(Offset(0, groundY), Offset(x2, groundY), groundPaint);

    // Montecito/césped (placeholder simple)
    if (grassT > 0) {
      Paint grassPaint = Paint()..color = const Color(0xFF7DAA74);
      double moundW = size.width * 0.44 * grassT;
      double moundH = size.height * 0.10 * grassT;

      Rect mound = Rect.fromCenter(
        center: Offset(size.width * 0.72, groundY),
        width: moundW,
        height: moundH,
      );
      canvas.drawOval(mound, grassPaint);
    }

    // Árbol placeholder (se alinea a la derecha antes de muñequitos)
    double baseTreeLeft = size.width * 0.56;
    double shift = size.width * 0.05 * alignT;

    Rect treeBox = Rect.fromLTWH(
      baseTreeLeft + shift,
      size.height * 0.10,
      size.width * 0.36,
      size.height * 0.76,
    );

    Paint treePaint = Paint()..color = const Color(0x223A2E2A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(treeBox, const Radius.circular(14)),
      treePaint,
    );

    // Muñequitos placeholder (aparecen después del align)
    if (charsT > 0) {
      Paint charsPaint =
      Paint()..color = const Color(0x553A2E2A).withOpacity(charsT);

      Rect charsBox = Rect.fromLTWH(
        treeBox.left + size.width * 0.04,
        size.height * 0.70,
        size.width * 0.26,
        size.height * 0.14,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(charsBox, const Radius.circular(14)),
        charsPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant LoveScenePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.started != started;
  }
}
