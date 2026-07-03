import 'dart:async';
import 'package:namizo/domain/auth/repository.dart';
import 'package:namizo/domain/auth/session.dart';
import 'tokens.dart';

class AuthRepositoryImpl implements AuthRepository {
  final TokenStorage _tokenStorage;
  final _sessionController = StreamController<AuthSession?>.broadcast();

  AuthRepositoryImpl(this._tokenStorage);

  @override
  Future<void> login(String accessToken) async {
    await _tokenStorage.saveToken(accessToken);
    _sessionController.add(AuthSession(accessToken: accessToken));
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.deleteToken();
    _sessionController.add(null);
  }

  @override
  Future<AuthSession?> getSession() async {
    final token = await _tokenStorage.getToken();
    if (token == null || token.isEmpty) return null;
    return AuthSession(accessToken: token);
  }

  @override
  Stream<AuthSession?> watchSession() => _sessionController.stream;

  @override
  Future<bool> isAuthenticated() async {
    final session = await getSession();
    return session != null;
  }
}
