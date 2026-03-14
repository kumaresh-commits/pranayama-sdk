import 'package:flutter_test/flutter_test.dart';
import 'package:pranayama_sdk/sdk/pranayama_sdk.dart';

void main() {
  test('BreathingTechnique ratios are correct', () {
    final beginner = BreathingTechniques.presets[0];
    expect(beginner.ratio, [1, 1, 1]);
    expect(beginner.cycleDuration(4), 12);
  });

  test('BreathingEngine starts and stops', () {
    final engine = BreathingEngine(
      technique: BreathingTechniques.presets[0],
      baseUnit: 4,
    );
    expect(engine.isRunning, false);
    engine.start();
    expect(engine.isRunning, true);
    engine.stop();
    expect(engine.isRunning, false);
    engine.dispose();
  });
}
