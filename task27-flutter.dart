import 'package:flutter/material.dart';

class Task27Flutter extends StatefulWidget {
  const Task27Flutter({super.key});

  @override
  State<Task27Flutter> createState() => _Task27FlutterState();
}

class _Task27FlutterState extends State<Task27Flutter> {
   List<Map<String, dynamic>> _notifications = [
    {
      'id': 1,
      'title': 'Security Alert: New login detected',
      'icon': Icons.security,
      'color': Colors.redAccent,
    },
    {
      'id': 2,
      'title': 'Payment Successful: Invoice #1024',
      'icon': Icons.payment,
      'color': Colors.green,
    },
    {
      'id': 3,
      'title': 'Update Available: Version 2.1.0',
      'icon': Icons.system_update,
      'color': Colors.blue,
    },
    {
      'id': 4,
      'title': 'Account Verified Successfully',
      'icon': Icons.verified_user,
      'color': const Color.fromARGB(255, 159, 232, 76),
    },
    {
      'id': 5,
      'title': 'Storage Warning: 90% full',
      'icon': Icons.warning,
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Task 27: Custom Styled List')),
      body: _notifications.isEmpty
          ?  Center(child: Text('No notifications left'))
          : ListView.builder(
              padding:  EdgeInsets.all(8.0),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final item = _notifications[index];
                return Card(
                  elevation: 2,
                  margin:  EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 4,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item['color'].withOpacity(0.2),
                      child: Icon(item['icon'], color: item['color']),
                    ),
                    title: Text(
                      item['title'],
                      style:  TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    trailing: IconButton(
                      icon:  Icon(Icons.delete_outline),
                      color: Colors.red[400],
                      onPressed: () {
                        setState(() {
                          _notifications.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
