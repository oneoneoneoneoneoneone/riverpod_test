import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_test/auth_repository.dart';
import 'package:flutter_riverpod_test/model.dart';
import 'package:flutter_riverpod_test/storage_helper.dart';

class AuthProvider extends Notifier<AuthData> {
  late final AuthRepository _repo = AuthRepository(StorageManager());

  AuthProvider();

  @override
  AuthData build() {
    return AuthData();
  }

  login() async {
    // emit()과 다르게 값이 같아도 리스너 호출됨
    _repo.saveToken('kk');
    _repo.saveUserInfo(User(id: 'hihi'));
    String accessToken = await _repo.getToken() ?? '';
    User? user = await _repo.getUserInfo();
    state = AuthData(accessToken: accessToken, user: user);
  }

  logout() {
    _repo.clearAll();
    state = AuthData();
  }
}
