import 'package:flutter/material.dart';
import '../models/task.dart';

class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _showOnboarding = true;

  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Study Flutter',
      category: 'School',
      priority: Priority.high,
      notes: 'Finish the exam app requirements',
      createdAt: DateTime.now(),
    ),
    Task(
      id: '2',
      title: 'Buy groceries',
      category: 'Personal',
      priority: Priority.medium,
      notes: 'Milk, eggs, bread',
      createdAt: DateTime.now(),
    ),
  ];

  String _query = '';

  ThemeMode get themeMode => _themeMode;
  bool get showOnboarding => _showOnboarding;

  List<Task> get tasks {
    if (_query.trim().isEmpty) return List.unmodifiable(_tasks);

    final q = _query.toLowerCase();
    return _tasks.where((t) {
      return t.title.toLowerCase().contains(q) ||
          t.category.toLowerCase().contains(q) ||
          t.notes.toLowerCase().contains(q);
    }).toList(growable: false);
  }

  void setSearchQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void finishOnboarding() {
    _showOnboarding = false;
    notifyListeners();
  }

  void toggleDarkMode(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void addTask(Task task) {
    _tasks.insert(0, task);
    notifyListeners();
  }

  void updateTask(Task updated) {
    final index = _tasks.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      _tasks[index] = updated;
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void reorderTasks(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final item = _tasks.removeAt(oldIndex);
    _tasks.insert(newIndex, item);
    notifyListeners();
  }

  void toggleCompleted(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(completed: !_tasks[index].completed);
      notifyListeners();
    }
  }
}