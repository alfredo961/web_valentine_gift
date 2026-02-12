import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../models/love_config.dart';
import '../models/love_counter.dart';

final Provider<LoveConfig> loveConfigProvider = Provider<LoveConfig>((ref) {
  return LoveConfig.v1();
});

final StateProvider<bool> loveStartedProvider = StateProvider<bool>((ref) {
  return false;
});

final NotifierProvider<LoveCounterNotifier, LoveCounter> loveCounterProvider =
    NotifierProvider<LoveCounterNotifier, LoveCounter>(LoveCounterNotifier.new);

class LoveCounterNotifier extends Notifier<LoveCounter> {
  Timer? _timer;

  @override
  LoveCounter build() {
    LoveConfig config = ref.read(loveConfigProvider);

    ref.onDispose(() {
      _timer?.cancel();
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state = _calcNow(config);
    });

    return _calcNow(config);
  }

  void refreshNow() {
    LoveConfig config = ref.read(loveConfigProvider);
    state = _calcNow(config);
  }

  LoveCounter _calcNow(LoveConfig config) {
    DateTime nowUtc = DateTime.now().toUtc();
    Duration delta = nowUtc.difference(config.startUtc);
    return LoveCounter.fromDuration(delta);
  }
}
