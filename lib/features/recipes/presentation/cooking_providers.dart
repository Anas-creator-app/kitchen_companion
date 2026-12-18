import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurrentStepNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void next(int totalSteps) {
    if (state < totalSteps - 1) state++;
  }

  void previous() {
    if (state > 0) state--;
  }
}

final currentStepProvider =
    NotifierProvider.autoDispose<CurrentStepNotifier, int>(
  CurrentStepNotifier.new,
);