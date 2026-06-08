import 'package:flutter/material.dart';

class Task12Flutter extends StatefulWidget {
  const Task12Flutter({super.key});

  @override
  State<Task12Flutter> createState() => _Task12FlutterState();
}

class _Task12FlutterState extends State<Task12Flutter> {


  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
     
      backgroundColor: _isDarkMode ? Colors.grey[850] : Colors.white,
      appBar: AppBar(
        title:  Text('Color Toggle App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isDarkMode ? 'Dark Mode is ON' : 'Dark Mode is OFF',
              style: TextStyle(
                fontSize: 24,
                color: _isDarkMode ? Colors.white : Colors.black,
              ),
            ),
             SizedBox(height: 20),

            Switch(
              value: _isDarkMode,
              onChanged: (newValue) {
                setState(() {
                  _isDarkMode = newValue;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
