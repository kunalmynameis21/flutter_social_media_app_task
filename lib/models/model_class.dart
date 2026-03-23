class Post {
  String id;
  String text;
  List<String> mediaPaths;
  String visibility;
  DateTime createdAt;

  Post({
    required this.id,
    required this.text,
    required this.mediaPaths,
    required this.visibility,
    required this.createdAt,
  });
}