import 'package:flutter/material.dart';

import 'package:lab04_navigation/models/task.dart';

/// S2: returns a new task to Home when a non-empty title is submitted.
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add · 67124875')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          autofocus: true,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            labelText: 'Task title',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (text) {
            final title = text.trim();
            if (title.isEmpty) return;
            Navigator.pop(context, Task(title));
          },
        ),
      ),
    );
  }
}
