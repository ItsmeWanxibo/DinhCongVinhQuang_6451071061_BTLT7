import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/api_utils.dart';
import '../widget/user_form.dart';      // Import widget con
import '../widget/response_display.dart'; // Import widget con

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  bool _isLoading = true;
  String _serverInfo = "Chưa có dữ liệu mới";

  @override
  void initState() {
    super.initState();
    _fetchUser();
  }

  void _fetchUser() async {
    try {
      User user = await ApiUtils.getUser();
      _nameController.text = user.name;
      _emailController.text = user.email;
      setState(() => _isLoading = false);
    } catch (e) {
      print(e);
    }
  }

  void _onUpdate() async {
    if (_formKey.currentState!.validate()) {
      User updatedUser = User(id: 1, name: _nameController.text, email: _emailController.text);
      final res = await ApiUtils.updateUser(updatedUser);

      if (res.statusCode == 200) {
        setState(() => _serverInfo = res.body);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Update Success!')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 4: Update User')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            UserForm(
              formKey: _formKey,
              nameController: _nameController,
              emailController: _emailController,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _onUpdate, child: const Text('Lưu thay đổi')),
            const SizedBox(height: 30),
            ResponseDisplay(data: _serverInfo), // Widget hiển thị Output
          ],
        ),
      ),
    );
  }
}