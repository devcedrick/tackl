import 'package:flutter/material.dart';
import '../models/task_filter.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class FilterChips extends StatefulWidget {
  const FilterChips({super.key});

  @override
  State<FilterChips> createState() => _FilterChipsState();
}

class _FilterChipsState extends State<FilterChips> {
  TaskFilter _selectedFilter = TaskFilter.all;

  Widget _buildChip(TaskFilter filter, String label, Color color) {
    final isSelected = _selectedFilter == filter;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() {
          _selectedFilter = selected ? filter : TaskFilter.all;
          Provider.of<TodoProvider>(context, listen: false).setFilter(filter);
        });
      },
      backgroundColor: color.withValues(alpha: 0.2),
      selectedColor: color.withValues(alpha: 0.8),
      labelStyle: TextStyle(
        fontSize: 10,
        color: isSelected ? Colors.white : Colors.black87
      ),
      shape: StadiumBorder(),
      showCheckmark: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row( // ✅ Row naturally sizes to children
          children: [
            _buildChip(TaskFilter.all, 'All', Colors.grey),
            const SizedBox(width: 8),
            _buildChip(TaskFilter.urgent, 'Urgent', Colors.red),
            const SizedBox(width: 8),
            _buildChip(TaskFilter.important, 'Important', Colors.orange),
            const SizedBox(width: 8),
            _buildChip(TaskFilter.upcoming, 'Upcoming', Colors.green),
          ],
        ),
      ),
    );
  }
}
