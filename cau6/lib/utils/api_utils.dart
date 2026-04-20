import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiUtils {
  // Sử dụng dummyjson vì nó hỗ trợ search query param rất tốt
  static const String searchUrl = 'https://dummyjson.com/products/search';

  static Future<List<Product>> searchProducts(String keyword) async {
    // Tạo URL với query param: ?q=phone
    final response = await http.get(Uri.parse('$searchUrl?q=$keyword'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List list = data['products'];
      return list.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception('Lỗi khi tìm kiếm sản phẩm');
    }
  }
}