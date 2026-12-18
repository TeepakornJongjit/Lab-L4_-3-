import 'package:flutter/material.dart';

import 'package:lab04_navigation/models/task.dart';
import 'package:lab04_navigation/screens/add_screen.dart';
import 'package:lab04_navigation/screens/detail_screen.dart';

/// S1: the start screen and the hub of the navigation map.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _tasks = [
    Task('Read T4 notes', done: true),
    Task('Buy milk'),
    Task('Practice Navigator.pop'),
  ];

  Future<void> _openAdd() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute<Task>(builder: (_) => const AddScreen()),
    );
    if (!mounted || task == null) return;
    setState(() => _tasks.add(task));
  }

  Future<void> _openDetail(Task task) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (_) => DetailScreen(task: task)),
    );
    if (!mounted || done != true) return;
    setState(() => task.done = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L4 · 67124875')),
      body: ListView(
        children: [
          for (final task in _tasks)
            ListTile(
              title: Text(task.title),
              subtitle: Text(task.status),
              onTap: () => _openDetail(task),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
