// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
//
// import '../hive_database.dart';
//
// class PostScreen extends StatefulWidget {
//   const PostScreen({super.key});
//
//   @override
//   State<PostScreen> createState() => _PostScreenState();
// }
//
// class _PostScreenState extends State<PostScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final ImagePicker _picker = ImagePicker();
//     List<XFile> selectedImages = [];
//
//     Future<void> pickImages() async {
//       final images = await _picker.pickMultiImage();
//       if (images != null) {
//         setState(() {
//           selectedImages.addAll(images);
//         });
//       }
//     }
//     return Scaffold(
//       appBar: AppBar(title: Text("Post Screen"),centerTitle: true,),
//       body: SafeArea(child:
//       Column(
//         children: [
//           TextField(
//             decoration: InputDecoration(
//               hintText: "What's on your mind?",
//             ),
//           ),
//
//           ElevatedButton(
//             onPressed: pickImages,
//             child: Text("Add Media"),
//           ),
//
//           DropdownButton<String>(
//             value: visibility,
//             items: ["Public", "Friends", "Only Me"]
//                 .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                 .toList(),
//             onChanged: (val) {
//               setState(() => visibility = val!);
//             },
//           ),
//
//           ElevatedButton(
//             onPressed: postData,
//             child: Text("Post"),
//           ),
//         ],
//       )),
//     );
//
//   }
//   final ImagePicker _picker = ImagePicker();
//   List<XFile> selectedImages = [];
//
//   Future<void> pickImages() async {
//     final images = await _picker.pickMultiImage();
//     if (images != null) {
//       setState(() {
//         selectedImages.addAll(images);
//       });
//     }
//   }
//
//
// }
