import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_input.dart';
import '../widgets/task_summary.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // MOCK DATA: We will replace this with real storage in Phase 6
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Complete Flutter Phase 4',
      isCompleted: false,
      createdAt: DateTime.now(),
    ),
    Task(
      id: '2',
      title: 'Review Material 3 UI',
      isCompleted: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];

  int get _completedTasks => _tasks.where((t) => t.isCompleted).length;

  void _addTask(String title) {
    setState(() {
      _tasks.insert(
        0,
        Task(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title,
          isCompleted: false,
          createdAt: DateTime.now(),
        ),
      );
    });
  }

  void _toggleTask(Task task) {
    setState(() {
      final index = _tasks.indexOf(task);
      _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    });
  }

  // --- NEW: Updated _deleteTask with UNDO functionality ---
  void _deleteTask(Task task) {
    final int index = _tasks.indexOf(task);
    
    setState(() {
      _tasks.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${task.title}" deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: Colors.amber,
          onPressed: () {
            setState(() {
              // Re-insert the task at the exact index it was deleted from
              _tasks.insert(index, task);
            });
          },
        ),
      ),
    );
  }
  // -------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
      ),
      body: SafeArea(
        child: Center(
          // Center prevents layout from stretching too wide on Web
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                TaskSummary(
                  totalTasks: _tasks.length,
                  completedTasks: _completedTasks,
                ),
                TaskInput(onAddTask: _addTask),
                Expanded(
                  child: _tasks.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          itemCount: _tasks.length,
                          itemBuilder: (context, index) {
                            final task = _tasks[index];
                            return TaskTile(
                              task: task,
                              onToggle: () => _toggleTask(task),
                              onDelete: () => _deleteTask(task),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'No tasks yet!',
            style: TextStyle(fontSize: 20, color: Colors.grey.shade600, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Add a task above to get started.',
            style: TextStyle(color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}