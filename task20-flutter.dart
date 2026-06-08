import 'package:flutter/material.dart';

class Task20Flutter extends StatefulWidget {
  const Task20Flutter({super.key});

  @override
  State<Task20Flutter> createState() => _Task20FlutterState();
}

class _Task20FlutterState extends State<Task20Flutter> {
   List<Map<String, dynamic>> _tasks = [];
   TextEditingController _taskController = TextEditingController();

  void _addTask() {
    if (_taskController.text.trim().isNotEmpty) {
      setState(() {
        _tasks.add({
          'title': _taskController.text.trim(),
          'isCompleted': false,
        });
        _taskController.clear();
      });
    }
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task 20: Task Manager')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      labelText: 'New Task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _addTask,
                  style: ElevatedButton.styleFrom(minimumSize: Size(60, 55)),
                  child: Icon(Icons.add),
                ),
              ],
            ),
            SizedBox(height: 24),
            Expanded(
              child: _tasks.isEmpty
                  ? Center(child: Text('No tasks added yet'))
                  : ListView.builder(
                      itemCount: _tasks.length,
                      itemBuilder: (context, index) {
                        return CheckboxListTile(
                          title: Text(
                            _tasks[index]['title'],
                            style: TextStyle(
                              decoration: _tasks[index]['isCompleted']
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          value: _tasks[index]['isCompleted'],
                          onChanged: (bool? value) {
                            setState(() {
                              _tasks[index]['isCompleted'] = value ?? false;
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
