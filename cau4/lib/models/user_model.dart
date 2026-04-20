class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  // Chuyển từ JSON sang Object (dùng cho GET)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }

  // Chuyển từ Object sang Map (dùng cho PUT)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
    };
  }
}