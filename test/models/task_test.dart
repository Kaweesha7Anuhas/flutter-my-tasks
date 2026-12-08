import 'package:flutter_test/flutter_test.dart';
import 'package:my_tasks/models/task.dart';

void main() {
  group('Task Model', () {
    final testDate = DateTime(2026, 12, 8, 10, 0, 0);
    final task = Task(
      id: '1',
      title: 'Buy groceries',
      isCompleted: false,
      createdAt: testDate,
    );

    test('should create a Task instance correctly', () {
      expect(task.id, '1');
      expect(task.title, 'Buy groceries');
      expect(task.isCompleted, false);
      expect(task.createdAt, testDate);
    });

    test('should convert Task to JSON', () {
      final jsonMap = task.toJson();
      expect(jsonMap['id'], '1');
      expect(jsonMap['title'], 'Buy groceries');
      expect(jsonMap['isCompleted'], false);
      expect(jsonMap['createdAt'], testDate.toIso8601String());
    });

    test('should create Task from JSON', () {
      final jsonMap = {
        'id': '2',
        'title': 'Walk the dog',
        'isCompleted': true,
        'createdAt': '2026-12-08T10:00:00.000',
      };
      final newTask = Task.fromJson(jsonMap);
      
      expect(newTask.id, '2');
      expect(newTask.title, 'Walk the dog');
      expect(newTask.isCompleted, true);
      expect(newTask.createdAt, DateTime(2026, 12, 8, 10, 0, 0));
    });

    test('copyWith should create a new task with updated fields', () {
      final updatedTask = task.copyWith(title: 'Buy milk', isCompleted: true);
      
      expect(updatedTask.id, task.id); // ID should remain unchanged
      expect(updatedTask.title, 'Buy milk'); // Title changed
      expect(updatedTask.isCompleted, true); // Status changed
      expect(updatedTask.createdAt, task.createdAt); // Date unchanged
    });
  });
}