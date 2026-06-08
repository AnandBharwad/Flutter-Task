import 'package:flutter/material.dart';

class Task18Flutter extends StatefulWidget {
  const Task18Flutter({super.key});

  @override
  State<Task18Flutter> createState() => _Task18FlutterState();
}

class _Task18FlutterState extends State<Task18Flutter> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _commentController = TextEditingController();
  
  String _selectedCategory = 'Bug Report';
   List<String> _categories = ['Bug Report', 'Feature Request', 'General Feedback', 'Other'];

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Task 18: Feedback Form'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration:  InputDecoration(
                    labelText: 'Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration:  InputDecoration(
                    labelText: 'Feedback Category',
                    border: OutlineInputBorder(),
                  ),
                  items: _categories.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      if (newValue != null) {
                        _selectedCategory = newValue;
                      }
                    });
                  },
                ),
                 SizedBox(height: 16),
                TextFormField(
                  controller: _commentController,
                  maxLines: 4,
                  decoration:  InputDecoration(
                    labelText: 'Comments',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your comments';
                    }
                    return null;
                  },
                ),
                 SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(content: Text('Feedback Submitted')),
                        );
                      }
                    },
                    child:  Text('Submit Feedback'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}