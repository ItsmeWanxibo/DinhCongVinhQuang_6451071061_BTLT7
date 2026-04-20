import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiUtils {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  // Lấy danh sách task mẫu
  static Future<List<Task>> fetchTasks() async {
    final response = await http.get(Uri.parse('$baseUrl?_limit=10'));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((json) => Task.fromJson(json)).toList();
    }
    throw Exception('Failed to load tasks');
  }

  // Gửi request DELETE lên server
  static Future<bool> deleteTask(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200;
  }
}