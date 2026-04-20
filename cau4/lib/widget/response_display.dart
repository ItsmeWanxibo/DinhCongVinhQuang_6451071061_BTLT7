import 'package:flutter/material.dart';

class ResponseDisplay extends StatelessWidget {
  final String data;

  const ResponseDisplay({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Dữ liệu từ Server:", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(data, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        ],
      ),
    );
  }
}