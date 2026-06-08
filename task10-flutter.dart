import 'package:flutter/material.dart';

class Task10Flutter extends StatefulWidget {
  const Task10Flutter({super.key});

  @override
  State<Task10Flutter> createState() => _Task10FlutterState();
}

class _Task10FlutterState extends State<Task10Flutter> {
  int cartCount = 0;

   List<String> items = [
    'Wireless Headphones',
    'Gaming Mouse',
    'Mechanical Keyboard',
    'Smart Watch',
    'Bluetooth Speaker',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tech Shop'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              children: [
                Icon(Icons.shopping_cart),
                SizedBox(width: 4),
                Text(
                  '$cartCount',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
            trailing: ElevatedButton(
              onPressed: () {
                setState(() {
                  cartCount++;
                });
              },
              child: Text('Add to Cart'),
            ),
          );
        },
      ),
    );
  }
}
