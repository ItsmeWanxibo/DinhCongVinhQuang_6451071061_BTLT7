class Product {
  final int id;
  final String title;
  final String category;

  Product({required this.id, required this.title, required this.category});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      category: json['category'],
    );
  }
}