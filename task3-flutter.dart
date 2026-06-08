import 'package:flutter/material.dart';

class Task3Flutter extends StatefulWidget {
  const Task3Flutter({super.key});

  @override
  State<Task3Flutter> createState() => _Task3FlutterState();
}

class _Task3FlutterState extends State<Task3Flutter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text("Text with FontSize 45", style: TextStyle(fontSize: 45)),
            Text(
              "Text with Color Blue",
              style: TextStyle(fontSize: 45, color: Colors.blue),
            ),
            Text(
              "Text with FontWeight Bold",
              style: TextStyle(
                fontSize: 45,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
