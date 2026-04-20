import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiUtils {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/users/1';

  // Lấy dữ liệu user cũ (GET)
  static Future<User> getUser() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load user');
    }
  }

  // Cập nhật thông tin user (PUT)
  static Future<http.Response> updateUser(User user) async {
    final response = await http.put(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(user.toJson()),
    );
    return response;
  }
}