import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/todo_model.dart';
import '../models/task_filter.dart';

class TodoProvider extends ChangeNotifier {
  List<TodoTask> _tasks = [];
  TaskFilter _selectedFilter = TaskFilter.all;
  bool _isLoaded = false;

  // --- Getters ---
  List<TodoTask> get tasks => _tasks;
  TaskFilter get selectedFilter => _selectedFilter;
  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((task) => task.isDone).length;
  int get pendingTasks => _tasks.where((task) => !task.isDone).length;
  bool get isLoaded => _isLoaded;

  List<TodoTask> get filteredTasks {
    List<TodoTask> filtered;

    if (_selectedFilter == TaskFilter.all) {
      filtered = _tasks;
    } else {
      filtered = _tasks.where((task) => !task.isDone).where((task) {
        switch (_selectedFilter) {
          case TaskFilter.urgent:
            return task.priority == Priority.urgent;
          case TaskFilter.important:
            return task.priority == Priority.important;
          case TaskFilter.upcoming:
            return task.priority == Priority.upcoming;
          case TaskFilter.all:
            return true;
        }
      }).toList();
    }

    filtered.sort((a, b) {
      if (a.isDone && !b.isDone) return 1;
      if (!a.isDone && b.isDone) return -1;
      return a.dueDate.compareTo(b.dueDate);
    });

    return filtered;
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksJson = prefs.getString('tasks');

    if (tasksJson != null) {
      final List<dynamic> decoded = jsonDecode(tasksJson);
      _tasks = decoded.map((json) => TodoTask.fromJson(json)).toList();
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      _tasks.map((task) => task.toJson()).toList(),
    );
    await prefs.setString('tasks', encoded);
  }

  // --- Methods (now with auto-save) ---
  Future<void> addTask(
    String title,
    DateTime dueDate,
    Priority priority,
    String? imgPath,
  ) async {
    final uuid = Uuid();
    _tasks.insert(
      0,
      TodoTask(
        id: uuid.v4(),
        title: title,
        dueDate: dueDate,
        priority: priority,
        imgPath: imgPath
      ),
    );
    await _saveTasks();
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
    await _saveTasks(); // ✅ Save after deleting
    notifyListeners();
  }

  void setFilter(TaskFilter filter) {
    _selectedFilter = filter;
    notifyListeners();
    // No need to save filter (it's just UI state)
  }

  Future<void> toggleTaskDone(String id) async {
    final task = _tasks.firstWhere((task) => task.id == id);
    task.isDone = !task.isDone;
    await _saveTasks(); // ✅ Save after toggling
    notifyListeners();
  }

  Future<void> clearAllTasks() async {
    _tasks.clear();
    await _saveTasks();
    notifyListeners();
  }
}
