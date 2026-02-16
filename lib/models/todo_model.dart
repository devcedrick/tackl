import 'package:flutter/material.dart';
import 'package:telos/models/task_filter.dart';

enum Priority {
  urgent,
  important,
  upcoming
}

class TodoTask {
  final String id;
  final String title;
  final DateTime dueDate;
  final Priority priority;
  bool isDone;
  final String? imgPath;

  TodoTask({
    required this.id,
    required this.title,
    required this.dueDate,
    required this.priority,
    this.isDone = false,
    this.imgPath,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'dueDate': dueDate.toIso8601String(),
      'priority': priority.toString().split('.').last, // 'urgent', 'important', etc.
      'isDone': isDone,
      'imgPath': imgPath
    };
  }

  factory TodoTask.fromJson(Map<String, dynamic> json) {
    return TodoTask(
      id: json['id'],
      title: json['title'],
      dueDate: DateTime.parse(json['dueDate']),
      priority: Priority.values.firstWhere(
            (e) => e.toString().split('.').last == json['priority'],
      ),
      isDone: json['isDone'] ?? false,
      imgPath: json['imgPath'],
    );
  }
}