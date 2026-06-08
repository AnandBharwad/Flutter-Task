import 'package:flutter/material.dart';

class Task11Flutter extends StatefulWidget {
  const Task11Flutter({super.key});

  @override
  State<Task11Flutter> createState() => _Task11Flutter();
}

class _Task11Flutter extends State<Task11Flutter> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text('Current Value:', style: TextStyle(fontSize: 20)),
            Text(
              '$_counter',
              style:  TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
             SizedBox(height: 30),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center, 
              children: [
               
               
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _counter--; // Subtracts 1 from the counter
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child:  Text(
                    '-',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
                 SizedBox(width: 20),
                 
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _counter++; // Adds 1 to the counter
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child:  Text(
                    '+',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
