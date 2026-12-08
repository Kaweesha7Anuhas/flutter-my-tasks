import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_tasks/widgets/task_input.dart';

void main() {
  testWidgets('TaskInput shows error when submitted empty', (
    WidgetTester tester,
  ) async {
    // 1. Build our TaskInput widget in the test environment
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskInput(
            onAddTask: (title) {
              // We don't need to do anything here for this test
            },
          ),
        ),
      ),
    );

    // 2. Find the Add button and tap it without entering text
    final addButton = find.byType(FilledButton);
    await tester.tap(addButton);
    await tester.pumpAndSettle(); // Wait for the UI to rebuild

    // 3. Verify that the error text appears on screen
    expect(find.text('Task title cannot be empty'), findsOneWidget);
  });
}
