import 'dart:io';
import '../video_widget.dart';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {

  @override
  Widget build(BuildContext context) {
    var box = Hive.box('posts');

    return Scaffold(
      appBar: AppBar(
        title: Text("Feed Screen"),
        centerTitle: true,
      ),

      // ✅ FIX 1: Remove Column, use ListView directly
      body: box.isEmpty
          ? Center(child: Text("No Posts Yet"))
          : ListView.builder(
        itemCount: box.length,
        itemBuilder: (context, index) {

          final post = box.getAt(index);

          // ✅ FIX 2: Read Map data correctly
          final text = post['text'] ?? '';
          final mediaPaths = List<String>.from(post['mediaPaths'] ?? []);
          final visibility = post['visibility'] ?? '';
          final createdAt = DateTime.parse(post['createdAt']);

          return Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // TEXT
                  if (text.isNotEmpty)
                    Text(
                      text,
                      style: TextStyle(fontSize: 16),
                    ),

                  SizedBox(height: 8),

                  // IMAGES
                  Wrap(
                    spacing: 8,
                    children: mediaPaths.map<Widget>((path) {

                      final file = File(path);

                      if (path.endsWith(".mp4") || path.endsWith(".mov")) {
                        return VideoWidget(path: path); // 🎬 VIDEO
                      }

                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          file,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      );

                    }).toList(),
                  ),

                  SizedBox(height: 8),

                  // VISIBILITY
                  Text("🌍 $visibility"),

                  // TIME
                  Text(
                    timeAgo(createdAt),
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // TIME FUNCTION
  String timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);

    if (diff.inMinutes < 1) return "Just now";
    if (diff.inHours < 1) return "${diff.inMinutes} min ago";
    if (diff.inDays < 1) return "${diff.inHours} hrs ago";

    return "${diff.inDays} days ago";
  }
}