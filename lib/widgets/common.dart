import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';

class StatPill extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String? label;

  const StatPill({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.value,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 18),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          if (label != null) ...[
            const SizedBox(height: 2),
            Text(label!,
                style: const TextStyle(
                    fontSize: 11, color: AppColors.textSecondary)),
          ],
        ],
      ),
    );
  }
}

class DifficultyChip extends StatelessWidget {
  final String label;
  const DifficultyChip({super.key, required this.label});

  Color get _color {
    switch (label) {
      case 'Mudah':
        return AppColors.difficultyEasy;
      case 'Sulit':
        return AppColors.difficultyHard;
      default:
        return AppColors.difficultyMedium;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
            color: _color, fontSize: 11.5, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class TagChip extends StatelessWidget {
  final String label;
  final Color color;
  const TagChip({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
            color: color, fontSize: 11.5, fontWeight: FontWeight.w700),
      ),
    );
  }
}
