import 'package:flutter/material.dart';
import '../sdk/pranayama_sdk.dart';
import 'widgets/technique_card.dart';
import 'widgets/phase_cards.dart';
import 'widgets/breathing_circle.dart';
import 'widgets/info_panel.dart';
import 'widgets/progress_bar.dart';

const _phaseColors = [
  Color(0xFF639922), // Inhale
  Color(0xFFBA7517), // Hold
  Color(0xFF185FA5), // Exhale
];

class PranayamaScreen extends StatefulWidget {
  const PranayamaScreen({super.key});

  @override
  State<PranayamaScreen> createState() => _PranayamaScreenState();
}

class _PranayamaScreenState extends State<PranayamaScreen> {
  int _selectedIndex = 0;
  int _baseUnit = 4;
  late BreathingEngine _engine;
  BreathingState? _currentState;
  bool _isRunning = false;

  BreathingTechnique get _technique => BreathingTechniques.presets[_selectedIndex];

  @override
  void initState() {
    super.initState();
    _engine = BreathingEngine(
      technique: _technique,
      baseUnit: _baseUnit,
    );
    _engine.onTick.listen((state) {
      if (mounted) setState(() => _currentState = state);
    });
  }

  @override
  void dispose() {
    _engine.dispose();
    super.dispose();
  }

  void _selectTechnique(int index) {
    setState(() {
      _selectedIndex = index;
      _isRunning = false;
      _currentState = null;
    });
    _engine.stop();
    _engine.technique = _technique;
  }

  void _setBaseUnit(int value) {
    setState(() {
      _baseUnit = value;
      if (_isRunning) {
        _engine.updateBaseUnit(value);
      } else {
        _engine.baseUnit = value;
      }
    });
  }

  void _toggleRun() {
    setState(() {
      _isRunning = !_isRunning;
      if (_isRunning) {
        _engine.baseUnit = _baseUnit;
        _engine.technique = _technique;
        _engine.start();
      } else {
        _engine.stop();
        _currentState = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final iS = _technique.inhaleDuration(_baseUnit);
    final hS = _technique.holdDuration(_baseUnit);
    final oS = _technique.exhaleDuration(_baseUnit);

    final progressColor = _currentState != null
        ? _phaseColors[_currentState!.phase.phaseIndex]
        : _technique.color;
    final progress = _currentState?.cycleProgress ?? 0.0;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              // Header
              Text(
                'Pranayama breathing ratios',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                'Select a technique, choose your base unit, then press Start',
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),

              // Technique grid
              TechniqueGrid(
                selectedIndex: _selectedIndex,
                onSelect: _selectTechnique,
              ),
              const SizedBox(height: 18),

              // Phase cards
              PhaseCards(
                inhaleSeconds: iS,
                holdSeconds: hS,
                exhaleSeconds: oS,
              ),
              const SizedBox(height: 16),

              // Breathing circle
              BreathingCircle(
                state: _currentState,
                idleColor: _technique.color,
              ),
              const SizedBox(height: 12),

              // Progress bar
              BreathingProgressBar(
                progress: progress,
                color: progressColor,
              ),
              const SizedBox(height: 14),

              // Controls row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Base unit: ',
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: _baseUnit,
                        isDense: true,
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        items: const [
                          DropdownMenuItem(value: 1, child: Text('1 sec')),
                          DropdownMenuItem(value: 2, child: Text('2 sec')),
                          DropdownMenuItem(value: 4, child: Text('4 sec')),
                          DropdownMenuItem(value: 6, child: Text('6 sec')),
                        ],
                        onChanged: (v) {
                          if (v != null) _setBaseUnit(v);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: _toggleRun,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      _isRunning ? 'Stop' : 'Start',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Info panel
              InfoPanel(
                technique: _technique,
                baseUnit: _baseUnit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
