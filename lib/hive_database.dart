// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
// import 'package:social_media_app/screens/Feed%20Screen.dart';
// import 'package:uuid/uuid.dart';
//
// import 'models/model_class.dart';
//
// void postData() async {
//   final post = Post(
//     id: Uuid().v4(),
//     text: textController.text,
//     mediaPaths: selectedImages.map((e) => e.path).toList(),
//     visibility: visibility,
//     createdAt: DateTime.now(),
//   );
//
//   var box = await Hive.openBox('posts');
//   box.add(post);
//
//   Navigator.push(context,
//       MaterialPageRoute(builder: (_) => FeedScreen()));
// }