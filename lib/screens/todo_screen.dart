import 'package:flutter/material.dart';
import '../widgets/add_task_widget.dart';
import '../widgets/todo_list.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/appbar_widget.dart';
import '../widgets/filter_chips.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/progress_summary.dart';

class TodoScreen extends StatefulWidget {
  final String title;
  const TodoScreen({super.key, required this.title});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  void _showAddSheet() {
    // final todoProvider = context.read<TodoProvider>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        // ✅ Pass the provider to the bottom sheet
        return ChangeNotifierProvider.value(
          value: Provider.of<TodoProvider>(context, listen: false),
          child: const AddTaskSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppbarWidget(
        title: widget.title,
        subtitle: 'What are we going to tackl today?',
      ),
      body: Consumer<TodoProvider>(
        builder: (context, todoProvider, child) {
          return Column(
            crossAxisAlignment: .start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ProgressSummary(
                completedTasks: todoProvider.completedTasks,
                pendingTasks: todoProvider.pendingTasks,
                totalTasks: todoProvider.totalTasks,
              ),
              FilterChips(),
              Expanded(
                child: todoProvider.filteredTasks.isEmpty
                    ? EmptyState()
                    : TodoList(),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddSheet,
        tooltip: 'Add a new goal',
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        icon: const Icon(Icons.add),
        label: const Text(
          'New Task',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.8),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
