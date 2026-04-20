import 'package:flutter/material.dart';
import '../views/home_screen.dart'; // Đảm bảo tên file đúng

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const CreatePostScreen(), // Chạy màn hình tạo bài viết
    );
  }
}