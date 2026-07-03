import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  final _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'anilist_token', value: token.trim());
  }

  Future<String?> getToken() async {
    final token = await _storage.read(key: 'anilist_token');
    return token?.trim();
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: 'anilist_token');
  }
}
