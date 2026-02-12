import 'package:flutter/material.dart';

import '../../features/love_card/presentation/pages/love_card_page.dart';
import 'theme/app_theme.dart';

class LoveApp extends StatelessWidget {
  const LoveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const LoveCardPage(),
    );
  }
}
