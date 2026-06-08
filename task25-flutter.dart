import 'package:flutter/material.dart';

class Task25Flutter extends StatefulWidget {
  const Task25Flutter({super.key});

  @override
  State<Task25Flutter> createState() => _Task25FlutterState();
}

class _Task25FlutterState extends State<Task25Flutter> {
   List<String> _todoList = [];
   TextEditingController _textController = TextEditingController();

  void _addTodoItem() {
    if (_textController.text.trim().isNotEmpty) {
      setState(() {
        _todoList.add(_textController.text.trim());
        _textController.clear();
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task 25: Swipe To-Do List')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      labelText: 'Add a new task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _addTodoItem,
                  style: ElevatedButton.styleFrom(minimumSize: Size(60, 55)),
                  child: Icon(Icons.add),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: _todoList.isEmpty
                  ? Center(child: Text('No tasks yet. Add some!'))
                  : ListView.builder(
                      itemCount: _todoList.length,
                      itemBuilder: (context, index) {
                        final item = _todoList[index];
                        return Dismissible(
                          key: Key(item + index.toString()),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20.0),
                            child: Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (direction) {
                            setState(() {
                              _todoList.removeAt(index);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('$item dismissed')),
                            );
                          },
                          child: Card(child: ListTile(title: Text(item))),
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
