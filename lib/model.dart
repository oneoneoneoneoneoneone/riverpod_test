import 'dart:convert';

class AuthData {
  String accessToken;
  User? user;

  AuthData({this.accessToken = '', this.user});
}

class User {
  String id;
  String name;
  String type;

  User({this.id = '', this.name = '', this.type = ''});

  String toJson() {
    return jsonEncode({'id': id, 'name': name, 'type': type});
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
    );
  }
}
