import 'package:flutter/material.dart';

void main() {
  print('--- main() is running! App is starting. ---');
  runApp(const LearningApp());
}

// 1. STATELESS WIDGET
// This widget never changes once it is built.
class LearningApp extends StatelessWidget {
  const LearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    print('--- LearningApp build() is running ---');
    return MaterialApp(
      title: 'Learning Sandbox',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SandboxScreen(),
    );
  }
}

// 2. STATEFUL WIDGET
// This widget can change its appearance over time.
class SandboxScreen extends StatefulWidget {
  const SandboxScreen({super.key});

  @override
  State<SandboxScreen> createState() => _SandboxScreenState();
}

// The State class holds the variables that will change.
class _SandboxScreenState extends State<SandboxScreen> {
  int _counter = 0;
  Color _backgroundColor = Colors.white;

  // 3. LIFECYCLE: initState
  // Runs exactly once when the widget is inserted into the tree.
  @override
  void initState() {
    super.initState();
    print('--- SandboxScreen initState() called. Widget is on screen. ---');
  }

  // 3. LIFECYCLE: dispose
  // Runs exactly once when the widget is removed from the tree.
  @override
  void dispose() {
    print('--- SandboxScreen dispose() called. Widget is gone. ---');
    super.dispose();
  }

  // 4. STATE MANAGEMENT: setState
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  // 5. BUILD CONTEXT
  // context is a handle to the widget's location in the tree.
  // We use it here to find the nearest ScaffoldMessenger to show a SnackBar.
  void _changeBackground(BuildContext context) {
    setState(() {
      _backgroundColor = _backgroundColor == Colors.white 
          ? Colors.amber.shade100 
          : Colors.white;
    });

    // Show a SnackBar using the BuildContext
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Background color changed!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    print('--- SandboxScreen build() is running. Rebuilding UI. ---');

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text('Phase 2: Fundamentals'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Text('Increment'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _resetCounter,
              child: const Text('Reset to 0'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _changeBackground(context),
              child: const Text('Change Background & Show SnackBar'),
            ),
          ],
        ),
      ),
    );
  }
}