import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/app_card_shell.dart';
import '../../../../core/widgets/rotate_hint_overlay.dart';
import '../../state/love_providers.dart';
import '../../state/love_timeline.dart';
import '../canvas/love_canvas.dart';
import '../widgets/counter_block.dart';
import '../widgets/intro_cta.dart';
import '../widgets/typewriter_block.dart';

class LoveCardPage extends ConsumerStatefulWidget {
  const LoveCardPage({super.key});

  @override
  ConsumerState<LoveCardPage> createState() => _LoveCardPageState();
}

class _LoveCardPageState extends ConsumerState<LoveCardPage>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: LoveTimeline.totalSeconds),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(loveCounterProvider.notifier).refreshNow();
    }
  }

  void _start() {
    ref.read(loveStartedProvider.notifier).state = true;
    _controller.forward(from: 0);
    ref.read(loveCounterProvider.notifier).refreshNow();
  }

  @override
  Widget build(BuildContext context) {
    bool started = ref.watch(loveStartedProvider);
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      body: Stack(
        children: <Widget>[
          AppCardShell(
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (BuildContext context, Widget? child) {
                  double p = started ? _controller.value : 0;

                  return Stack(
                    children: <Widget>[
                      LoveCanvas(
                        progress: p,
                        started: started,
                      ),
                      if (started)
                        TypewriterBlock(
                          progress: p,
                        ),
                      if (started)
                        CounterBlock(
                          progress: p,
                        ),
                      if (!started)
                        IntroCta(
                          onTap: _start,
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
          if (orientation == Orientation.portrait)
            const RotateHintOverlay(text: 'Giralo para verlo mejor'),
        ],
      ),
    );
  }
}
