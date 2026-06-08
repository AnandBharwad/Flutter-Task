import 'package:flutter/material.dart';

class Task19Flutter extends StatefulWidget {
  const Task19Flutter({super.key});

  @override
  State<Task19Flutter> createState() => _Task19FlutterState();
}

class _Task19FlutterState extends State<Task19Flutter> {
   TextEditingController _searchController = TextEditingController();

   List<String> _allSuggestions = [
    'Apple',
    'Banana',
    'Cherry',
    'Date',
    'Fig',
    'Grape',
  ];

  List<String> _filteredSuggestions = [];

  @override
  void initState() {
    super.initState();
    _filteredSuggestions = _allSuggestions;
  }

  void _filterSearch(String query) {
    setState(() {
      _filteredSuggestions = _allSuggestions
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: 
       Text('Task 19: Search Bar')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              onChanged: _filterSearch,
              decoration: InputDecoration(
                labelText: 'Search',
                hintText: 'Type to search fruits...',
                prefixIcon:  Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon:  Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filterSearch('');
                        },
                      )
                    : null,
                border:  OutlineInputBorder(),
              ),
            ),
             SizedBox(height: 16),
            Expanded(
              child: _filteredSuggestions.isEmpty
                  ?  Center(child: Text('No results found'))
                  : ListView.builder(
                      itemCount: _filteredSuggestions.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(_filteredSuggestions[index]),
                          onTap: () {
                            _searchController.text =
                                _filteredSuggestions[index];
                            _filterSearch(_filteredSuggestions[index]);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
