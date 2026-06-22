import 'package:flutter/material.dart';
import '../models/notice.dart';
import '../widgets/notice_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Notice> notices = [];

  void addNotice(String title, String description) {
    setState(() {
      notices.add(
        Notice(
          title: title,
          description: description,
          date: DateTime.now(),
        ),
      );
    });
  }

  void deleteNotice(int index) {
    setState(() {
      notices.removeAt(index);
    });
  }

  void showAddNoticeDialog() {
    String title = "";
    String description = "";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Notice"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Title"),
              onChanged: (value) => title = value,
            ),
            TextField(
              decoration: InputDecoration(labelText: "Description"),
              onChanged: (value) => description = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (title.isNotEmpty && description.isNotEmpty) {
                addNotice(title, description);
              }
              Navigator.pop(context);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Digital Notice Board"),
      ),
      body: notices.isEmpty
          ? Center(child: Text("No notices yet"))
          : ListView.builder(
              itemCount: notices.length,
              itemBuilder: (context, index) {
                return NoticeCard(
                  notice: notices[index],
                  onDelete: () => deleteNotice(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddNoticeDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}