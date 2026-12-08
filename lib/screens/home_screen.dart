import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_storage_service.dart';
import '../widgets/task_input.dart';
import '../widgets/task_summary.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TaskStorageService _storageService = TaskStorageService();
  List<Task> _tasks = [];
  bool _isLoading = true;

  int get _completedTasks => _tasks.where((t) => t.isCompleted).length;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      final loadedTasks = await _storageService.loadTasks();
      if (mounted) {
        setState(() {
          _tasks = loadedTasks;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        _showErrorSnackBar('Failed to load tasks. Data might be corrupted.');
      }
    }
  }

  // Helper to save tasks and handle errors gracefully
  Future<void> _saveTasks() async {
    try {
      await _storageService.saveTasks(_tasks);
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Failed to save changes. Storage might be full.');
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red.shade800),
    );
  }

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
    _saveTasks();
  }

  void _toggleTask(Task task) {
    setState(() {
      final index = _tasks.indexOf(task);
      _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    });
    _saveTasks();
  }

  void _deleteTask(Task task) {
    final int index = _tasks.indexOf(task);

    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${task.title}" deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: Colors.amber,
          onPressed: () {
            setState(() {
              _tasks.insert(index, task);
            });
            _saveTasks();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
      ),
      // NEW: GestureDetector to dismiss keyboard when tapping outside
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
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
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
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
