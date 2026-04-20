import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiUtils {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<UserModel>> fetchUsers() async {
    final response = await http.get(Uri.parse('$_baseUrl/users'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Lỗi khi tải danh sách user: ${response.statusCode}');
    }
  }
}