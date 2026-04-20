import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/api_utils.dart';
import '../widget/user_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _results = [];
  bool _isLoading = false;
  final TextEditingController _searchController = TextEditingController();

  void _onSearch(String keyword) async {
    if (keyword.isEmpty) {
      setState(() => _results = []);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final products = await ApiUtils.searchProducts(keyword);
      setState(() {
        _results = products;
      });
    } catch (e) {
      print(e);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Products')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Nhập từ khóa (ví dụ: phone, laptop...)',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _onSearch('');
                  },
                ),
              ),
              onChanged: _onSearch, // Gọi API mỗi khi text thay đổi
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty
                ? const Center(child: Text('Không tìm thấy kết quả'))
                : ListView.builder(
              itemCount: _results.length,
              itemBuilder: (context, index) {
                return ProductItem(product: _results[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}