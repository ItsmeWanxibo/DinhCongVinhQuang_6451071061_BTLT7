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
  late Future<List<Post>> _futurePosts;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // Hàm load dữ liệu
  void _loadData() {
    setState(() {
      _futurePosts = ApiUtils.fetchPosts();
    });
  }

  // Hàm xử lý khi người dùng kéo xuống (Pull to refresh)
  Future<void> _onRefresh() async {
    _loadData(); // Gọi lại API
    await _futurePosts; // Chờ cho đến khi dữ liệu xong để đóng animation refresh
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tin tức mới nhất')),
      body: RefreshIndicator(
        onRefresh: _onRefresh, // Animation refresh sẽ chạy ở đây
        child: FutureBuilder<List<Post>>(
          future: _futurePosts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return ListView( // ListView để vẫn có thể pull to refresh khi lỗi
                children: [
                  Center(child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text('Lỗi: ${snapshot.error}'),
                  )),
                ],
              );
            } else if (snapshot.hasData) {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  return NewsTile(post: snapshot.data![index]);
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}