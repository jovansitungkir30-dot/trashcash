
class User {
  final String id;
  final String email;
  final String password;
  final String name;
  final String role;
  final Map<String, double>? location;
  final String description;
  final String createdAt;

  User({
    required this.id,
    required this.email,
    required this.password,
    required this.name,
    required this.role,
    this.location,
    required this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'password': password,
        'name': name,
        'role': role,
        'location': location,
        'description': description,
        'createdAt': createdAt,
      };

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'],
        email: json['email'],
        password: json['password'],
        name: json['name'],
        role: json['role'],
        location: json['location'] != null
            ? Map<String, double>.from(json['location'])
            : null,
        description: json['description'],
        createdAt: json['createdAt'],
      );
}