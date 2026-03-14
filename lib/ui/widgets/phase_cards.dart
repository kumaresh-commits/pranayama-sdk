import 'package:flutter/material.dart';

class PhaseCards extends StatelessWidget {
  final int inhaleSeconds;
  final int holdSeconds;
  final int exhaleSeconds;

  const PhaseCards({
    super.key,
    required this.inhaleSeconds,
    required this.holdSeconds,
    required this.exhaleSeconds,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _PhaseCard(
          label: 'Inhale',
          seconds: inhaleSeconds,
          backgroundColor: const Color(0xFFEAF3DE),
          borderColor: const Color(0xFF3B6D11),
          textColor: const Color(0xFF173404),
        ),
        const SizedBox(width: 8),
        _PhaseCard(
          label: 'Hold',
          seconds: holdSeconds,
          backgroundColor: const Color(0xFFFAEEDA),
          borderColor: const Color(0xFF854F0B),
          textColor: const Color(0xFF412402),
        ),
        const SizedBox(width: 8),
        _PhaseCard(
          label: 'Exhale',
          seconds: exhaleSeconds,
          backgroundColor: const Color(0xFFE6F1FB),
          borderColor: const Color(0xFF185FA5),
          textColor: const Color(0xFF042C53),
        ),
      ],
    );
  }
}

class _PhaseCard extends StatelessWidget {
  final String label;
  final int seconds;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  const _PhaseCard({
    required this.label,
    required this.seconds,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor, width: 0.5),
        ),
        child: Column(
          children: [
            Text(
              '$seconds',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
            Text(
              'sec',
              style: TextStyle(fontSize: 10, color: textColor),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
