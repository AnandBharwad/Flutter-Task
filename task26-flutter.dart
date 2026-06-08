import 'package:flutter/material.dart';

class Task26Flutter extends StatefulWidget {
  const Task26Flutter({super.key});

  @override
  State<Task26Flutter> createState() => _Task26FlutterState();
}

class _Task26FlutterState extends State<Task26Flutter> {
   List<String> _items = List.generate(20, (index) => 'Item ${index + 1}');
   ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreItems();
    }
  }

  void _loadMoreItems() {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          int currentLength = _items.length;
          _items.addAll(
            List.generate(20, (index) => 'Item ${currentLength + index + 1}'),
          );
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task 26: Infinite Scrolling')),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: _items.length + 1,
        itemBuilder: (context, index) {
          if (index == _items.length) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: _isLoading
                    ? CircularProgressIndicator()
                    : SizedBox.shrink(),
              ),
            );
          }
          return ListTile(
            title: Text(_items[index]),
            leading: Icon(Icons.label),
          );
        },
      ),
    );
  }
}
