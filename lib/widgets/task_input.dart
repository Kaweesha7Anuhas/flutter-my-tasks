import 'package:flutter/material.dart';

class TaskInput extends StatefulWidget {
  final Function(String) onAddTask;

  const TaskInput({super.key, required this.onAddTask});

  @override
  State<TaskInput> createState() => _TaskInputState();
}

class _TaskInputState extends State<TaskInput> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose(); // Always dispose controllers to free memory
    super.dispose();
  }

  void _submitTask() {
    final title = _controller.text.trim();
    if (title.isEmpty) {
      setState(() => _errorText = 'Task title cannot be empty');
      return;
    }

    setState(() => _errorText = null);
    widget.onAddTask(title);
    _controller.clear();

    // Hide keyboard after adding
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              maxLength: 50, // <-- NEW: Enforces max length
              decoration: InputDecoration(
                hintText: 'Add a new task...',
                errorText: _errorText,
                counterText:
                    "", // <-- NEW: Hides the "0/50" counter to keep UI clean
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submitTask(),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 52, // Match the height of the TextField
            child: FilledButton(
              onPressed: _submitTask,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}
