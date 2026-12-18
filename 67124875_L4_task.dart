/// A task shown in the Lab L4 navigation demo.
class Task {
  Task(this.title, {this.done = false});

  final String title;
  bool done;

  String get status => done ? 'Done' : 'Open';
}
