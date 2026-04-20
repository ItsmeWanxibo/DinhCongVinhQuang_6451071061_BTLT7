import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiUtils {
  static const String apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  static Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      // Lấy 10 bài mới nhất để dễ quan sát
      return data.take(10).map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Không thể tải tin tức');
    }
  }
}