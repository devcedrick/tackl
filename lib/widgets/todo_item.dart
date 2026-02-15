import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Run 'flutter pub add intl' for date formatting
import '../models/todo_model.dart';
import '../widgets/priority_chip.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class TodoItem extends StatelessWidget {
  final TodoTask task;
  final VoidCallback onDelete;

  const TodoItem({super.key, required this.task, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Formatting: "Feb 13 • 1:00 PM"
    final String formattedDate = DateFormat(
      'MMM d • h:mm a',
    ).format(task.dueDate);

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Provider.of<TodoProvider>(
                  context,
                  listen: false,
                ).toggleTaskDone(task.id);
              },
              child: Container(
                width: 24,
                height: 24,
                margin: const EdgeInsets.only(right: 12, top: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: task.isDone
                        ? colorScheme.primary
                        : colorScheme.outline,
                    width: 2,
                  ),
                  color: task.isDone ? colorScheme.primary : Colors.transparent,
                ),
                child: task.isDone
                    ? Icon(Icons.check, size: 16, color: colorScheme.onPrimary)
                    : null,
              ),
            ),

            // MIDDLE: Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      color: colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      decoration: task.isDone
                          ? TextDecoration.lineThrough
                          : null,
                      // When the task is done, make the text slightly less prominent
                      decorationColor: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: 14,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        formattedDate,
                        style: TextStyle(
                          color: colorScheme.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (!task.isDone)
                    PriorityChip(priority: task.priority),
                ],
              ),
            ),

            // RIGHT: Delete button at top
            IconButton(
              icon: Icon(
                Icons.delete_outline_rounded,
                color: colorScheme.error,
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext ctx) {
                    return AlertDialog(
                      title: const Text('Delete Task'),
                      content: const Text('Are you sure you want to permanently delete this task?'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                          },
                          child: const Text('Cancel',),
                        ),
                        TextButton(
                          onPressed: () {
                            // Close the dialog AND then call the original onDelete function
                            Navigator.of(ctx).pop();
                            onDelete();
                          },
                          child: Text(
                            'Delete',
                            style: TextStyle(color: colorScheme.error),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }
}
