import 'package:flutter/material.dart';

import '../painters/love_scene_painter.dart';

class LoveCanvas extends StatelessWidget {
  const LoveCanvas({
    super.key,
    required this.progress,
    required this.started,
  });

  final double progress;
  final bool started;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: LoveScenePainter(
          progress: progress,
          started: started,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
