import 'package:flutter/material.dart';

class Task8Flutter extends StatelessWidget {
  const Task8Flutter({super.key});

  @override
  Widget build(BuildContext context) {
     List<String> names = [
      'Alice',
      'Bob',
      'Charlie',
      'Diana',
      'Ethan',
      'Fiona',
      'George',
      'Hannah',
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('Names List')),
        body: ListView.builder(
          itemCount: names.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(names[index]),
              onTap: () {
                print('Name tapped');
              },
            );
          },
        ),
      ),
    );
  }
}
