import 'package:flutter/material.dart';
import 'package:love_card_web/src/app/theme/app_colors.dart';


class LoveConfig {
  const LoveConfig({
    required this.startUtc,
    required this.typewriterLines,
    required this.counterLines,
    required this.heartPalette,
  });

  final DateTime startUtc;
  final List<String> typewriterLines;
  final List<String> counterLines;
  final List<Color> heartPalette;

  static LoveConfig v1() {
    return LoveConfig(
      startUtc: DateTime.utc(2022, 12, 28, 6, 6), // 00:06 SV (UTC-6)
      typewriterLines: const <String>[
        'Te elijo.',
        'Una y otra vez.',
        '— I love you',
      ],
      counterLines: const <String>[
        'Y mirá cuánto tiempo llevamos…',
        'Y contando…',
      ],
      heartPalette: const <Color>[
        AppColors.heartWine,
        AppColors.heartRed,
        AppColors.heartCoral,
      ],
    );
  }
}
