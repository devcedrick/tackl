import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import './todo_item.dart';
import '../models/task_filter.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {

    return Consumer<TodoProvider>(
      builder: (context, todoProvider, child) {
        return ListView.builder(
          padding: const EdgeInsets.all(16).copyWith(bottom: 96).copyWith(top: 5),
          itemCount: todoProvider.filteredTasks.length,
          itemBuilder: (context, index) {
            final task = todoProvider.filteredTasks[index];
            if(task.isDone && todoProvider.selectedFilter != TaskFilter.all){
              return const SizedBox.shrink();
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TodoItem(
                task: task,
                onDelete: () => todoProvider.deleteTask(task.id),
              ),
            );
          },
        );
      },
    );
  }
}
