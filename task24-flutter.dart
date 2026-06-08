import 'package:flutter/material.dart';

class Task24Flutter extends StatefulWidget {
  const Task24Flutter({super.key});

  @override
  State<Task24Flutter> createState() => _Task24FlutterState();
}

class _Task24FlutterState extends State<Task24Flutter> {
  int _selectedIndex = 0;

  List<Widget> _tabs = [
     Center(child: Text('News Feed', style: TextStyle(fontSize: 24))),
     Center(child: Text('Messages', style: TextStyle(fontSize: 24))),
     Center(child: Text('Profile Screen', style: TextStyle(fontSize: 24))),
  ];

  List<String> _titles = ['News', 'Messages', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      body: _tabs[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'News'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
