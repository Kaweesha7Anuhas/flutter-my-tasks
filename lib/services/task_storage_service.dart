import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

class TaskStorageService {
  static const String _tasksKey = 'my_tasks_data';
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  // Save the list of tasks to local storage
  Future<void> saveTasks(List<Task> tasks) async {
    try {
      // 1. Convert the List<Task> to a List<Map<String, dynamic>>
      final List<Map<String, dynamic>> jsonList = tasks
          .map((task) => task.toJson())
          .toList();

      // 2. Convert the List to a JSON-formatted String
      final String jsonString = jsonEncode(jsonList);

      // 3. Save the String to SharedPreferences
      await _prefs.setString(_tasksKey, jsonString);
    } catch (e) {
      // We will improve this error handling in Phase 7
      print('Error saving tasks: $e');
      rethrow;
    }
  }

  // Load the list of tasks from local storage
  Future<List<Task>> loadTasks() async {
    try {
      final String? jsonString = await _prefs.getString(_tasksKey);

      // If no data exists yet, return an empty list
      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      // 1. Decode the String back into a List
      final List<dynamic> decodedList = jsonDecode(jsonString);

      // 2. Convert each item (which is a Map) back into a Task object
      return decodedList
          .map((item) => Task.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // If the JSON is corrupted, we catch the error and return an empty list
      print('Error loading tasks (data might be corrupted): $e');
      return [];
    }
  }
}
