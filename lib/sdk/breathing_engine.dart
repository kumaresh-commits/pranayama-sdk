import 'dart:async';
import 'breathing_technique.dart';
import 'breathing_phase.dart';

/// Snapshot of the breathing engine state at any given tick.
class BreathingState {
  final BreathingPhase phase;
  final int elapsed;       // seconds elapsed in current phase
  final int phaseDuration; // total seconds for current phase
  final int remaining;     // seconds remaining in current phase
  final double phaseProgress; // 0.0 → 1.0 within current phase
  final double cycleProgress; // 0.0 → 1.0 within entire cycle
  final int cycleElapsed;  // total seconds elapsed in cycle

  const BreathingState({
    required this.phase,
    required this.elapsed,
    required this.phaseDuration,
    required this.remaining,
    required this.phaseProgress,
    required this.cycleProgress,
    required this.cycleElapsed,
  });
}

/// Core breathing timer engine — pure Dart, no Flutter dependency.
///
/// Usage:
/// ```dart
/// final engine = BreathingEngine(
///   technique: BreathingTechniques.presets[0],
///   baseUnit: 4,
/// );
/// engine.onTick.listen((state) => print(state.phase));
/// engine.start();
/// ```
class BreathingEngine {
  BreathingTechnique technique;
  int baseUnit;

  Timer? _timer;
  bool _running = false;

  // Internal state
  int _phaseIndex = 0;
  int _elapsed = 0;
  int _cumulative = 0;
  int _phaseDuration = 0;
  int _cycleDuration = 0;

  final _tickController = StreamController<BreathingState>.broadcast();
  final _phaseChangeController = StreamController<BreathingPhase>.broadcast();
  final _cycleCompleteController = StreamController<int>.broadcast();
  int _cycleCount = 0;

  /// Emits a [BreathingState] every second while running.
  Stream<BreathingState> get onTick => _tickController.stream;

  /// Emits when the phase changes (inhale → hold → exhale → inhale...).
  Stream<BreathingPhase> get onPhaseChange => _phaseChangeController.stream;

  /// Emits the cycle number each time a full cycle completes.
  Stream<int> get onCycleComplete => _cycleCompleteController.stream;

  bool get isRunning => _running;

  BreathingEngine({
    required this.technique,
    this.baseUnit = 4,
  });

  void start() {
    if (_running) return;
    _running = true;
    _phaseIndex = 0;
    _elapsed = 0;
    _cumulative = 0;
    _cycleCount = 0;
    _cycleDuration = technique.cycleDuration(baseUnit);
    _phaseDuration = technique.ratio[0] * baseUnit;

    _emitState();
    _phaseChangeController.add(BreathingPhase.inhale);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _elapsed++;
      if (_elapsed >= _phaseDuration) {
        _cumulative += _phaseDuration;
        _phaseIndex = (_phaseIndex + 1) % 3;
        _elapsed = 0;
        _phaseDuration = technique.ratio[_phaseIndex] * baseUnit;

        if (_phaseIndex == 0) {
          _cumulative = 0;
          _cycleCount++;
          _cycleCompleteController.add(_cycleCount);
        }

        _phaseChangeController.add(BreathingPhase.values[_phaseIndex]);
      }
      _emitState();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _running = false;
    _phaseIndex = 0;
    _elapsed = 0;
    _cumulative = 0;
  }

  void toggle() {
    if (_running) {
      stop();
    } else {
      start();
    }
  }

  void updateTechnique(BreathingTechnique newTechnique) {
    final wasRunning = _running;
    if (wasRunning) stop();
    technique = newTechnique;
    if (wasRunning) start();
  }

  void updateBaseUnit(int newBaseUnit) {
    final wasRunning = _running;
    if (wasRunning) stop();
    baseUnit = newBaseUnit;
    if (wasRunning) start();
  }

  void _emitState() {
    final phase = BreathingPhase.values[_phaseIndex];
    final cycleElapsed = _cumulative + _elapsed;
    _tickController.add(BreathingState(
      phase: phase,
      elapsed: _elapsed,
      phaseDuration: _phaseDuration,
      remaining: _phaseDuration - _elapsed,
      phaseProgress: _phaseDuration > 0 ? _elapsed / _phaseDuration : 0,
      cycleProgress: _cycleDuration > 0 ? cycleElapsed / _cycleDuration : 0,
      cycleElapsed: cycleElapsed,
    ));
  }

  void dispose() {
    stop();
    _tickController.close();
    _phaseChangeController.close();
    _cycleCompleteController.close();
  }
}
