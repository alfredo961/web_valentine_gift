import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../src/app/theme/app_colors.dart';
import '../../models/love_config.dart';
import '../../state/love_providers.dart';
import '../../state/love_timeline.dart';
import 'typewriter_text.dart';

class TypewriterBlock extends ConsumerWidget {
  const TypewriterBlock({
    super.key,
    required this.progress,
  });

  final double progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    LoveConfig config = ref.watch(loveConfigProvider);

    double t = LoveTimeline.segment(
      progress,
      LoveTimeline.typewriterStart,
      LoveTimeline.typewriterEnd,
    );

    return Positioned(
      left: 18,
      top: 16,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: TypewriterText(
          lines: config.typewriterLines,
          progress: t,
          style: const TextStyle(
            fontSize: 18,
            height: 1.25,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ),
    );
  }
}
