import 'package:flutter/material.dart';

class ProgressSummary extends StatelessWidget {
  final int completedTasks;
  final int pendingTasks;
  final int totalTasks;

  const ProgressSummary({
    super.key,
    required this.completedTasks,
    required this.pendingTasks,
    required this.totalTasks,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final double completionPercentage = totalTasks > 0
        ? (completedTasks / totalTasks * 100)
        : 0.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          // LEFT: Compact Circular Chart
          _buildCircularChart(
            context: context,
            percentage: completionPercentage,
            colorScheme: colorScheme,
          ),

          const SizedBox(width: 20),

          // RIGHT: Horizontal Stats
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCompactStat(
                  context: context,
                  label: 'Total',
                  value: totalTasks.toString(),
                  colorScheme: colorScheme,
                ),
                _buildCompactStat(
                  context: context,
                  label: 'Done',
                  value: completedTasks.toString(),
                  colorScheme: colorScheme,
                ),
                _buildCompactStat(
                  context: context,
                  label: 'Pending',
                  value: pendingTasks.toString(),
                  colorScheme: colorScheme,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Compact Circular Progress Chart
  Widget _buildCircularChart({
    required BuildContext context,
    required double percentage,
    required ColorScheme colorScheme,
  }) {
    return SizedBox(
      width: 70,
      height: 70,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Circle
          SizedBox(
            width: 70,
            height: 70,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 8,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                colorScheme.surfaceContainerHighest,
              ),
            ),
          ),

          // Progress Circle
          SizedBox(
            width: 70,
            height: 70,
            child: CircularProgressIndicator(
              value: percentage / 100,
              strokeWidth: 8,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                colorScheme.primary,
              ),
              strokeCap: StrokeCap.round,
            ),
          ),

          // Percentage Text in Center
          Text(
            '${percentage.toStringAsFixed(0)}%',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }

  // Compact Stat (Vertical Layout)
  Widget _buildCompactStat({
    required BuildContext context,
    required String label,
    required String value,
    required ColorScheme colorScheme,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}