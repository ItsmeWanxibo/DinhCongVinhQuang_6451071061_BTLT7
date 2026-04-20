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
  List<Task> tasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    try {
      final data = await ApiUtils.fetchTasks();
      setState(() {
        tasks = data;
        isLoading = false;
      });
    } catch (e) {
      print(e);
    }
  }

  void _handleDelete(int id) async {
    // 1. Gọi API DELETE
    bool success = await ApiUtils.deleteTask(id);

    if (success) {
      // 2. Xóa item khỏi UI bằng setState
      setState(() {
        tasks.removeWhere((task) => task.id == id);
      });

      // 3. Hiển thị Snackbar thông báo
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task deleted successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quản lý Task (Delete API)')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskItem(
            task: tasks[index],
            onDelete: () => _handleDelete(tasks[index].id),
          );
        },
      ),
    );
  }
}