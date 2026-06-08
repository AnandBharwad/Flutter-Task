import 'package:flutter/material.dart';

class Task2Flutter extends StatefulWidget {
  const Task2Flutter({super.key});

  @override
  State<Task2Flutter> createState() => _Task2FlutterState();
}

class _Task2FlutterState extends State<Task2Flutter> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    void increment() {
      setState(() {
        count++;
      });
    }

    return Scaffold(
      body: Column(
        children: [
          Text("$count", style: TextStyle(fontSize: 30)),
          SizedBox(height: 10),
          FloatingActionButton(onPressed: increment, child: Icon(Icons.add)),
        ],
      ),
    );
  }
}
