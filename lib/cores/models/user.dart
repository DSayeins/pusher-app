import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String name;
  final String email;
  final String token;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });

  User copyWith({int? id, String? name, String? email, String? token}) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      token: token ?? this.token,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'email': email, 'token': token};
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: (map['id'] ?? 0) as int,
      name: (map['name'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      token: (map['token'] ?? '') as String,
    );
  }

  @override
  List<Object> get props => [id, name, email, token];
}
