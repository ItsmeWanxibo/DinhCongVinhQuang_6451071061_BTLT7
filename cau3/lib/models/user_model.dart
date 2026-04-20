class Post {
  final int? id;
  final String title;
  final String body;
  final int userId;

  Post({this.id, required this.title, required this.body, required this.userId});

  // Chuyển từ Object sang JSON để gửi lên server
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'userId': userId,
    };
  }
}