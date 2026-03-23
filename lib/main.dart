import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:social_media_app/screens/Post%20Screen.dart';
import 'package:social_media_app/screens/create_screen.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox('posts');
  runApp(MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CreatePostScreen(),
    );
  }
}
