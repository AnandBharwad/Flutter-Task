import 'package:flutter/material.dart';

class Task23Flutter extends StatefulWidget {
  const Task23Flutter({super.key});

  @override
  State<Task23Flutter> createState() => _Task23FlutterState();
}

class _Task23FlutterState extends State<Task23Flutter> {
  int _selectedIndex = 0;

   List<Widget> _screens = [
     Center(child: Text('Home Screen', style: TextStyle(fontSize: 24))),
     Center(child: Text('Profile Screen', style: TextStyle(fontSize: 24))),
     Center(
      child: Text('Settings Screen', style: TextStyle(fontSize: 24)),
    ),
  ];

   List<String> _titles = ['Home', 'Profile', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      body: _screens[_selectedIndex],
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
             DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Navigation Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading:  Icon(Icons.home),
              title:  Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () {
                setState(() {
                  _selectedIndex = 0;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading:  Icon(Icons.person),
              title:  Text('Profile'),
              selected: _selectedIndex == 1,
              onTap: () {
                setState(() {
                  _selectedIndex = 1;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading:  Icon(Icons.settings),
              title:  Text('Settings'),
              selected: _selectedIndex == 2,
              onTap: () {
                setState(() {
                  _selectedIndex = 2;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
