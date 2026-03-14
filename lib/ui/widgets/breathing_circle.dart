import 'dart:math';
import 'package:flutter/material.dart';
import '../../sdk/breathing_phase.dart';
import '../../sdk/breathing_engine.dart';

/// Phase colors matching the original HTML design.
const _phaseColors = [
  Color(0xFF639922), // Inhale - green
  Color(0xFFBA7517), // Hold - amber
  Color(0xFF185FA5), // Exhale - blue
];

class BreathingCircle extends StatelessWidget {
  final BreathingState? state;
  final Color idleColor;
  final double size;

  const BreathingCircle({
    super.key,
    this.state,
    this.idleColor = const Color(0xFF639922),
    this.size = 180,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _CirclePainter(
              state: state,
              idleColor: idleColor,
              trackColor: Theme.of(context).dividerColor,
            ),
          ),
          _CenterLabel(state: state),
        ],
      ),
    );
  }
}

class _CenterLabel extends StatelessWidget {
  final BreathingState? state;

  const _CenterLabel({this.state});

  @override
  Widget build(BuildContext context) {
    final isRunning = state != null;
    final color = isRunning ? _phaseColors[state!.phase.phaseIndex] : Theme.of(context).colorScheme.onSurfaceVariant;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          isRunning ? state!.phase.label : 'Ready',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          isRunning ? '${state!.remaining}' : '—',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
        if (isRunning)
          Text(
            'sec left',
            style: TextStyle(
              fontSize: 10,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _CirclePainter extends CustomPainter {
  final BreathingState? state;
  final Color idleColor;
  final Color trackColor;

  _CirclePainter({
    this.state,
    required this.idleColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;

    // Track circle
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawCircle(center, radius, trackPaint);

    // Active color
    final Color activeColor;
    double sweepAngle = 0;
    double ballAngle = -pi / 2; // top of circle

    if (state != null) {
      activeColor = _phaseColors[state!.phase.phaseIndex];
      final progress = state!.phaseProgress;

      switch (state!.phase) {
        case BreathingPhase.inhale:
          sweepAngle = 2 * pi * progress;
          break;
        case BreathingPhase.hold:
          sweepAngle = 2 * pi; // full circle during hold
          break;
        case BreathingPhase.exhale:
          sweepAngle = 2 * pi * (1 - progress);
          break;
      }

      // Ball position based on cycle progress
      ballAngle = -pi / 2 + 2 * pi * state!.cycleProgress;
    } else {
      activeColor = idleColor;
    }

    // Arc
    if (sweepAngle > 0) {
      final arcPaint = Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        sweepAngle,
        false,
        arcPaint,
      );
    }

    // Ball indicator
    final ballX = center.dx + radius * cos(ballAngle);
    final ballY = center.dy + radius * sin(ballAngle);
    final ballPaint = Paint()..color = state != null ? _phaseColors[state!.phase.phaseIndex] : idleColor;
    canvas.drawCircle(Offset(ballX, ballY), 5, ballPaint);
  }

  @override
  bool shouldRepaint(covariant _CirclePainter oldDelegate) => true;
}
