import 'package:flutter/material.dart';

import 'package:lab04_navigation/models/task.dart';

/// S3: receives one task and returns true when it is marked done.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final AppLifecycleListener _app;

  @override
  void initState() {
    super.initState();
    debugPrint('Detail: initState');
    _app = AppLifecycleListener(
      onPause: () => debugPrint('App: paused'),
    );
  }

  @override
  void dispose() {
    _app.dispose();
    debugPrint('Detail: dispose');
    super.dispose();
  }

  void _done() => Navigator.pop(context, true);

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    return Scaffold(
      appBar: AppBar(title: Text('${task.title} · 67124875')),
      body: Center(
        child: FilledButton(
          onPressed: _done,
          child: const Text('Mark done'),
        ),
      ),
    );
  }
}
