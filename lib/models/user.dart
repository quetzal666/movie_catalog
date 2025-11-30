class User {
  final String id;
  final String email;
  final String password;
  final bool isAdmin;

  User({
    required this.id,
    required this.email,
    required this.password,
    this.isAdmin = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'isAdmin': isAdmin,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      isAdmin: map['isAdmin'] ?? false,
    );
  }
}