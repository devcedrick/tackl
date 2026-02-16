import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import '../models/todo_model.dart';
import '../widgets/priority_chip.dart';
import '../widgets/image_thumbnail.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class TodoItem extends StatelessWidget {
  final TodoTask task;
  final VoidCallback onDelete;

  const TodoItem({super.key, required this.task, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final String formattedDate = DateFormat('MMM d • h:mm a').format(task.dueDate);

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
            // LEFT: Checkbox
            GestureDetector(
              onTap: () {
                Provider.of<TodoProvider>(context, listen: false)
                    .toggleTaskDone(task.id);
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
                  // Title
                  Text(
                    task.title,
                    style: TextStyle(
                      color: colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      decoration: task.isDone ? TextDecoration.lineThrough : null,
                      decorationColor: colorScheme.onSecondaryContainer,
                    ),
                  ),

                  // Image Thumbnail
                  if (task.imgPath != null && task.imgPath!.isNotEmpty && !task.isDone)
                    ImageThumbnail(imagePath: task.imgPath!),

                  const SizedBox(height: 6),

                  // Date/Time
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

                  // Priority Chip
                  if (!task.isDone) PriorityChip(priority: task.priority),
                ],
              ),
            ),

            // RIGHT: Delete button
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
                      content: const Text(
                          'Are you sure you want to permanently delete this task?'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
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