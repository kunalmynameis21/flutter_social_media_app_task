import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../models/model_class.dart';
import 'Feed Screen.dart';

class CreatePostScreen extends StatefulWidget {
  @override
  _CreatePostScreenState createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {

  TextEditingController textController = TextEditingController();
  List<XFile> selectedImages = [];
  String visibility = "Public";

  double opacity = 0.0; // ✅ FIXED

  final ImagePicker _picker = ImagePicker();

  // PICK MEDIA
  Future<void> pickMedia() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    final XFile? video = await _picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (file != null) {
      selectedImages.add(file);
    }

    if (video != null) {
      selectedImages.add(video);
    }

    setState(() {
      opacity = 1.0; // ✅ animate
    });
  }

  bool isVideo(String path) {
    return path.endsWith(".mp4") || path.endsWith(".mov");
  }

  // POST DATA
  void postData() async {

    if (textController.text.isEmpty && selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please add text or media")),
      );
      return;
    }

    final post = Post(
      id: Uuid().v4(),
      text: textController.text,
      mediaPaths: selectedImages.map((e) => e.path).toList(),
      visibility: visibility,
      createdAt: DateTime.now(),
    );

    var box = await Hive.openBox('posts');

    box.add({
      "id": post.id,
      "text": post.text,
      "mediaPaths": post.mediaPaths,
      "visibility": post.visibility,
      "createdAt": post.createdAt.toString(),
    });

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FeedScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope( // ✅ FIXED POSITION
      onWillPop: () async {
        if (textController.text.isNotEmpty || selectedImages.isNotEmpty) {
          return await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("Discard Post?"),
              content: Text("You have unsaved changes"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text("Cancel"),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text("Discard"),
                ),
              ],
            ),
          );
        }
        return true;
      },

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text("Create Post"),
          actions: [
            TextButton(
              onPressed: postData,
              child: Text(
                "POST",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),

        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [

              // TEXT FIELD
              TextField(
                controller: textController,
                decoration: InputDecoration(
                  hintText: "What's on your mind?",
                ),
              ),

              SizedBox(height: 10),

              // BUTTON
              ElevatedButton(
                onPressed: pickMedia,
                child: Text("Add Media"),
              ),

              SizedBox(height: 10),

              // ✅ ANIMATED PREVIEW
              AnimatedOpacity(
                duration: Duration(milliseconds: 500),
                opacity: opacity,
                child: Wrap(
                  spacing: 8,
                  children: selectedImages.map((file) {
                    final path = file.path;

                    if (isVideo(path)) {
                      return Icon(Icons.video_library, size: 100);
                    } else {
                      return Image.file(
                        File(path),
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      );
                    }
                  }).toList(),
                ),
              ),

              SizedBox(height: 10),

              // DROPDOWN
              DropdownButton<String>(
                value: visibility,
                items: ["Public", "Friends", "Only Me"]
                    .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    visibility = val!;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}