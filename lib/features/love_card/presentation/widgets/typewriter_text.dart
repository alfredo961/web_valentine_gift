import 'package:flutter/material.dart';

class TypewriterText extends StatelessWidget {
  const TypewriterText({
    super.key,
    required this.lines,
    required this.progress,
    required this.style,
  });

  final List<String> lines;
  final double progress;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    String full = lines.join('\n');
    int len = full.length;

    int count = (len * progress).floor();
    if (count < 0) {
      count = 0;
    }
    if (count > len) {
      count = len;
    }

    String shown = full.substring(0, count);

    return Text(
      shown,
      style: style,
    );
  }
}
