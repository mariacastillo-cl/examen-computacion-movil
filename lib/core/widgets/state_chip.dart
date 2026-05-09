import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StateChip extends StatelessWidget {
  final String state;

  const StateChip({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final isActive = state.toLowerCase().startsWith('activ');
    final color = isActive ? AppColors.success : AppColors.danger;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        state,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
