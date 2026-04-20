import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiUtils {
  // Sử dụng API mẫu từ FakeStoreAPI
  static Future<Product> fetchProductDetail(int id) async {
    final response = await http.get(Uri.parse('https://fakestoreapi.com/products/$id'));

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Không thể tải chi tiết sản phẩm');
    }
  }
}