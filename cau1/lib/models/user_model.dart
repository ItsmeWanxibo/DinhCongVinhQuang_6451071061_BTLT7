class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String company;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.company,
  });

  // Parse JSON → UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      website: json['website'] as String,
      company: (json['company'] as Map<String, dynamic>)['name'] as String,
    );
  }

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}