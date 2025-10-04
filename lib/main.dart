// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool isDarkmode = false;
  TextEditingController noteController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  List<Map<String, String>> allNotes = []; 
  List<String> categories = ["All", "Work", "Personal", "Ideas"];
  String selectedCategory = "All";
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      setState(() {
        searchQuery = searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    noteController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> filteredNotes = allNotes.where((note) {
      final matchesCategory = selectedCategory == "All" ||
          note['category'] == selectedCategory;
      final matchesSearch = note['text']!
          .toLowerCase()
          .startsWith(searchQuery);
      return matchesCategory && matchesSearch;
    }).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Notes',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkmode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70,
          leading: Icon(Icons.note),
          title: Text("My Notes", style: TextStyle(fontSize: 40)),
          backgroundColor: Colors.green,
          centerTitle: false,
          actions: [
            IconButton(
              iconSize: 30,
              icon: Icon(isDarkmode ? Icons.dark_mode : Icons.light_mode),
              onPressed: () {
                setState(() {
                  isDarkmode = !isDarkmode;
                });
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search Notes...",
                  labelText: "Search",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            if (searchQuery.isNotEmpty && filteredNotes.isNotEmpty)
              SizedBox(
                height: 150,
                child: ListView.builder(
                  itemCount: filteredNotes.length,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 3,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(10),
                      child: ListTile(
                        title: Text(filteredNotes[index]['text'] ?? ''),
                        onTap: () {
                          setState(() {
                            noteController.text = filteredNotes[index]['text'] ?? '';
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            Row(
              children: categories.map((category) {
                return Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child: MaterialButton(
                      color: selectedCategory == category
                          ? Colors.deepPurple
                          : Colors.purpleAccent,
                      onPressed: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(category),
                    ),
                  ),
                );
              }).toList(),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredNotes.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    child: ListTile(
                      isThreeLine: true,
                      title: Text(
                        filteredNotes[index]['text'] ?? '',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      subtitle: Text(
                        filteredNotes[index]['category'] ?? '',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      trailing: Icon(Icons.delete, color: Colors.red),
                      onTap: () {
                        setState(() {
                          allNotes.remove(filteredNotes[index]);
                        });
                      },
                    ),
                  );
                },
              ),
            )
          ],
        ),
        bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: noteController,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    hintText: "Add a new note...",
                    labelText: "New Note",
                    prefixIcon: Icon(Icons.note_add),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: IconButton(
                  padding: EdgeInsets.all(10),
                  iconSize: 40,
                  color: Colors.blue,
                  icon: Icon(Icons.add),
                  onPressed: () {
                    if (noteController.text.trim().isNotEmpty) {
                      setState(() {
                        allNotes.add({
                          'text': noteController.text.trim(),
                          'category': selectedCategory == "All"
                              ? "Uncategorized"
                              : selectedCategory,
                        });
                        noteController.clear();
                      });
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
