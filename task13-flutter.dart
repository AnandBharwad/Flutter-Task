import 'package:flutter/material.dart';

class Task13Flutter extends StatefulWidget {
  const Task13Flutter({super.key});

  @override
  State<Task13Flutter> createState() => _Task13FlutterState();
}

class _Task13FlutterState extends State<Task13Flutter> {
  String _currentImageUrl =
      'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=300';

  void _changeImage() {
    setState(() {
      _currentImageUrl =
          'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=300';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Image Changer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 300,
              child: Image.network(_currentImageUrl, fit: BoxFit.cover),
            ),
             SizedBox(height: 20),
            ElevatedButton(
              onPressed: _changeImage,
              child:  Text('Change Image'),
            ),
          ],
        ),
      ),
    );
  }
}
