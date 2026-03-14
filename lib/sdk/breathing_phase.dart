/// The three phases of a pranayama breathing cycle.
enum BreathingPhase {
  inhale,
  hold,
  exhale;

  String get label {
    switch (this) {
      case BreathingPhase.inhale:
        return 'Inhale';
      case BreathingPhase.hold:
        return 'Hold';
      case BreathingPhase.exhale:
        return 'Exhale';
    }
  }

  int get phaseIndex {
    switch (this) {
      case BreathingPhase.inhale:
        return 0;
      case BreathingPhase.hold:
        return 1;
      case BreathingPhase.exhale:
        return 2;
    }
  }
}
