
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myapp/src/data/models/task.dart';
import 'package:myapp/src/services/task_service.dart';

class TaskProvider with ChangeNotifier {
  final TaskService _taskService = TaskService();
  List<Task> _tasks = [];
  late StreamSubscription<List<Task>> _taskSubscription;

  List<Task> get tasks => _tasks;

  void init(String uid) {
    _taskSubscription = _taskService.getTasks(uid).listen((tasks) {
      _tasks = tasks;
      notifyListeners();
    });
  }

  Future<void> addTask(Task task) async {
    await _taskService.addTask(task);
  }

  Future<void> updateTask(Task task) async {
    await _taskService.updateTask(task);
  }

  Future<void> deleteTask(String id) async {
    await _taskService.deleteTask(id);
  }

  @override
  void dispose() {
    _taskSubscription.cancel();
    super.dispose();
  }
}
