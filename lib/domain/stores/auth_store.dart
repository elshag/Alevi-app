import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../entities/auth.dart';

part 'auth_store.g.dart';

@singleton
class AuthStore = _AuthStore with _$AuthStore;

abstract class _AuthStore with Store {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const String _authKey = 'auth-jwt';

  @observable
  bool isReady = false;

  @observable
  Auth? auth;

  @computed
  bool? get isAuthenticated => isReady ? (auth != null) : null;

  @action
  Future<void> initiate() async {
    try {
      final authJson = await _storage.read(key: _authKey);
      if (authJson != null) {
        // Parse JSON and set auth
        // For now, we'll just set isReady
        auth = null; // TODO: Parse from JSON
      }
      isReady = true;
    } catch (e) {
      isReady = true;
    }
  }

  @action
  Future<void> setAuth(Auth? newAuth) async {
    auth = newAuth;
    if (newAuth != null) {
      // Store auth in secure storage
      // await _storage.write(key: _authKey, value: jsonEncode(newAuth.toJson()));
    } else {
      await _storage.delete(key: _authKey);
    }
  }

  @action
  Future<void> signOut() async {
    await setAuth(null);
  }
}
