import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../src/app/theme/app_colors.dart';
import '../../models/love_config.dart';
import '../../models/love_counter.dart';
import '../../state/love_providers.dart';
import '../../state/love_timeline.dart';

class CounterBlock extends ConsumerWidget {
  const CounterBlock({
    super.key,
    required this.progress,
  });

  final double progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    LoveConfig config = ref.watch(loveConfigProvider);
    LoveCounter counter = ref.watch(loveCounterProvider);

    double t = LoveTimeline.segment(
      progress,
      LoveTimeline.groundStart,
      LoveTimeline.groundEnd,
    );

    return Positioned(
      left: 18,
      bottom: 16,
      child: Opacity(
        opacity: t,
        child: SizedBox(
          width: 360,
          child: DefaultTextStyle(
            style: const TextStyle(
              color: AppColors.ink,
              height: 1.2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(config.counterLines[0]),
                Text(config.counterLines[1]),
                const SizedBox(height: 6),
                Text(
                  '${counter.days} días ${counter.hours} horas ${counter.minutes} minutos ${counter.seconds} segundos',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
