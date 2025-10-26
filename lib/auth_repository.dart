import 'dart:convert';

import 'package:flutter_riverpod_test/model.dart';
import 'package:flutter_riverpod_test/storage_helper.dart';

class AuthRepository {
  final StorageManager storage;

  AuthRepository(this.storage);

  Future<void> saveToken(String token) => storage.write('token', token);
  Future<String?> getToken() => storage.read('token');

  Future<void> saveUserInfo(User user) => storage.write('user', user.toJson());
  Future<User?> getUserInfo() async {
    try {
      String user = await storage.read('user') ?? '';
      var json = jsonDecode(user);
      return User.fromJson(json);
    } catch (e) {}
    return null;
  }

  Future<void> clearAll() => storage.clear();
}
