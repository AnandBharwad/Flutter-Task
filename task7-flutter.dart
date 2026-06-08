import 'package:flutter/material.dart';

class Task7Flutter extends StatelessWidget {
  const Task7Flutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('My Image Grid')),
        // GridView.count is the simplest way to make a grid
        body: GridView.count(
          crossAxisCount: 4, // This forces exactly 4 images per row
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=300',
            ),
            Image.network(
              'https://images.unsplash.com/photo-1532274402911-5a369e4c4bb5?w=300',
            ),
          ],
        ),
      ),
    );
  }
}
