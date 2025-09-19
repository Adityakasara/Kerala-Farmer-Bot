// TODO Implement this library.
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  late Box farmerBox;
  final _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    farmerBox = Hive.box('farmerBox');
  }

  void _addTask() {
    final tasks = farmerBox.get('tasks', defaultValue: <String>[]);
    tasks.add(_taskController.text);
    farmerBox.put('tasks', tasks);
    _taskController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tasks = farmerBox.get('tasks', defaultValue: <String>[]);

    return Scaffold(
      appBar: AppBar(title: const Text("Smart Crop Calendar")),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text("Upcoming Tasks",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.check_box_outline_blank),
                title: Text(tasks[index]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(hintText: "New Task"),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _addTask,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
