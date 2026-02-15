import 'package:flutter/material.dart';
import '../models/todo_model.dart';

class PriorityChip extends StatelessWidget {
  final Priority priority;
  const PriorityChip({super.key, required this.priority});

  String _getChipText() {
    return switch (priority) {
      Priority.urgent => 'Urgent',
      Priority.important => 'Important',
      Priority.upcoming => 'Upcoming',
    };
  }

  Color _getChipBgColor() {
    return switch(priority) {
      Priority.urgent => Colors.red.shade200,
      Priority.important => Colors.orange.shade200,
      Priority.upcoming => Colors.green.shade200,
    };
  }

  Color _getChipTextColor() {
    return switch(priority) {
      Priority.urgent => Colors.red.shade900,
      Priority.important => Colors.orange.shade900,
      Priority.upcoming => Colors.green.shade900,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(_getChipText()),
      labelStyle: TextStyle(
        color: _getChipTextColor(),
        fontWeight: .w600,
        fontSize: 10,
      ),
      backgroundColor: _getChipBgColor(),
      padding: EdgeInsets.symmetric(horizontal: 8),
      shape: StadiumBorder(),
      side: BorderSide.none,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap
    );
  }
}
