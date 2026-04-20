import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.shopping_bag_outlined),
      title: Text(product.title),
      subtitle: Text(product.category),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
    );
  }
}