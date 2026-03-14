import 'dart:ui';

/// Represents a single pranayama breathing technique with its ratio and metadata.
class BreathingTechnique {
  final String level;
  final String name;
  final List<int> ratio; // [inhale, hold, exhale] multipliers
  final String effect;
  final String tip;
  final Color color;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  const BreathingTechnique({
    required this.level,
    required this.name,
    required this.ratio,
    required this.effect,
    required this.tip,
    required this.color,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });

  int get inhaleRatio => ratio[0];
  int get holdRatio => ratio[1];
  int get exhaleRatio => ratio[2];
  int get totalRatio => ratio[0] + ratio[1] + ratio[2];

  int inhaleDuration(int baseUnit) => ratio[0] * baseUnit;
  int holdDuration(int baseUnit) => ratio[1] * baseUnit;
  int exhaleDuration(int baseUnit) => ratio[2] * baseUnit;
  int cycleDuration(int baseUnit) => totalRatio * baseUnit;

  String ratioString() => '1 : ${ratio[1]} : ${ratio[2]}';
}

/// Predefined pranayama techniques matching the original HTML widget.
class BreathingTechniques {
  static const List<BreathingTechnique> presets = [
    BreathingTechnique(
      level: 'Beginner',
      name: 'Equal breathing',
      ratio: [1, 1, 1],
      effect: 'Basic calming, stress reduction',
      tip:
          'All 3 phases are exactly equal — easiest to learn. Great for daily stress relief and building breath awareness.',
      color: Color(0xFF639922),
      backgroundColor: Color(0xFFEAF3DE),
      borderColor: Color(0xFF3B6D11),
      textColor: Color(0xFF173404),
    ),
    BreathingTechnique(
      level: 'Intermediate',
      name: 'Classic pranayama',
      ratio: [1, 4, 2],
      effect: 'Deep relaxation, mental clarity',
      tip:
          'The hold is 4× the inhale. Deeply calms the nervous system. At 4 sec base: 4s inhale → 16s hold → 8s exhale.',
      color: Color(0xFF0F6E56),
      backgroundColor: Color(0xFFE1F5EE),
      borderColor: Color(0xFF0F6E56),
      textColor: Color(0xFF04342C),
    ),
    BreathingTechnique(
      level: 'Advanced',
      name: 'Advanced pranayama',
      ratio: [1, 16, 8],
      effect: 'Samadhi states, consciousness expansion',
      tip:
          'Hold is 16× the inhale. Only attempt after mastering 1:4:2. Use 1–2 sec base to start. Never strain.',
      color: Color(0xFF854F0B),
      backgroundColor: Color(0xFFFAEEDA),
      borderColor: Color(0xFF854F0B),
      textColor: Color(0xFF412402),
    ),
    BreathingTechnique(
      level: 'Master',
      name: 'Kaivalya technique',
      ratio: [1, 64, 32],
      effect: 'Kaivalya — absolute liberation',
      tip:
          'Symbolic and deeply spiritual. Use 1 sec base only. Never attempt without an experienced teacher. Intended for advanced yogis only.',
      color: Color(0xFF534AB7),
      backgroundColor: Color(0xFFEEEDFE),
      borderColor: Color(0xFF534AB7),
      textColor: Color(0xFF26215C),
    ),
  ];
}
