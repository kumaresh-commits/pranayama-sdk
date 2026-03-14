import 'package:flutter/material.dart';
import '../../sdk/breathing_technique.dart';

class TechniqueCard extends StatelessWidget {
  final BreathingTechnique technique;
  final bool isSelected;
  final VoidCallback onTap;

  const TechniqueCard({
    super.key,
    required this.technique,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? technique.backgroundColor : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? technique.borderColor : Theme.of(context).dividerColor,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              technique.level,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: technique.color,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              technique.ratioString(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: technique.color,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              technique.name,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 7),
            Container(
              padding: const EdgeInsets.only(top: 7),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 0.5,
                  ),
                ),
              ),
              child: Text(
                technique.effect,
                style: TextStyle(
                  fontSize: 11,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TechniqueGrid extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const TechniqueGrid({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.35,
      ),
      itemCount: BreathingTechniques.presets.length,
      itemBuilder: (context, index) {
        final technique = BreathingTechniques.presets[index];
        return TechniqueCard(
          technique: technique,
          isSelected: index == selectedIndex,
          onTap: () => onSelect(index),
        );
      },
    );
  }
}
