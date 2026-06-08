import 'package:flutter/material.dart';

class Task5Flutter extends StatelessWidget {
  const Task5Flutter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Responsive layout with Row"),
        backgroundColor: Colors.amberAccent,
      ),
      body: Row(
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.all(10),
              height: 450,
              width: MediaQuery.of(context).size.width * 0.33,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.pinkAccent,
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.all(10),

              height: 300,
              width: MediaQuery.of(context).size.width * 0.33,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color.fromARGB(255, 64, 255, 102),
              ),
            ),
          ),

          Expanded(
            child: Container(
              margin: EdgeInsets.all(10),

              height: 550,
              width: MediaQuery.of(context).size.width * 0.33,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color.fromARGB(255, 255, 160, 64),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
