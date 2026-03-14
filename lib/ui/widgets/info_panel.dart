import 'package:flutter/material.dart';
import '../../sdk/breathing_technique.dart';

class InfoPanel extends StatelessWidget {
  final BreathingTechnique technique;
  final int baseUnit;

  const InfoPanel({
    super.key,
    required this.technique,
    required this.baseUnit,
  });

  @override
  Widget build(BuildContext context) {
    final r = technique.ratio;
    final iS = technique.inhaleDuration(baseUnit);
    final hS = technique.holdDuration(baseUnit);
    final oS = technique.exhaleDuration(baseUnit);
    final tot = technique.cycleDuration(baseUnit);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).dividerColor,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cycle info text
          Text(
            '1 cycle = ${iS}s inhale + ${hS}s hold + ${oS}s exhale = $tot sec total',
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),

          // Ratio bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              height: 26,
              child: Row(
                children: [
                  Expanded(
                    flex: r[0],
                    child: Container(
                      color: const Color(0xFFC0DD97),
                      alignment: Alignment.center,
                      child: Text(
                        r[1] > 8 ? 'In' : 'Inhale (${r[0]})',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF27500A),
                        ),
                        overflow: TextOverflow.clip,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: r[1],
                    child: Container(
                      color: const Color(0xFFFAC775),
                      alignment: Alignment.center,
                      child: Text(
                        'Hold (${r[1]})',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF633806),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: r[2],
                    child: Container(
                      color: const Color(0xFFB5D4F4),
                      alignment: Alignment.center,
                      child: Text(
                        r[1] > 8 ? 'Out' : 'Exhale (${r[2]})',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF0C447C),
                        ),
                        overflow: TextOverflow.clip,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Legend
          Wrap(
            spacing: 12,
            children: [
              _LegendDot(color: const Color(0xFFC0DD97), label: 'Inhale — ${r[0]} part${r[0] > 1 ? 's' : ''}'),
              _LegendDot(color: const Color(0xFFFAC775), label: 'Hold — ${r[1]} parts'),
              _LegendDot(color: const Color(0xFFB5D4F4), label: 'Exhale — ${r[2]} part${r[2] > 1 ? 's' : ''}'),
            ],
          ),
          const SizedBox(height: 10),

          // Effect section
          Container(
            padding: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 0.5,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: technique.backgroundColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: technique.borderColor, width: 0.5),
                  ),
                  child: Text(
                    technique.level,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: technique.textColor,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${technique.effect}. ${technique.tip}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
