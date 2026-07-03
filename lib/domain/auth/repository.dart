import 'session.dart';

abstract class AuthRepository {
  Future<void> login(String accessToken);
  Future<void> logout();
  Future<AuthSession?> getSession();
  Stream<AuthSession?> watchSession();
  Future<bool> isAuthenticated();
}
