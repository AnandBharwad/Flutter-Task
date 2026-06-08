import 'package:flutter/material.dart';

class Task15Flutter extends StatelessWidget {
  const Task15Flutter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Task 15: Image Box Fit')),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          color: Colors.grey[300],
          child: Image.asset('assets/sample.jpg', fit: BoxFit.cover),
        ),
      ),
    );
  }
}
