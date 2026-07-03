import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/data/auth/tokens.dart';
import 'package:namizo/domain/auth/repository.dart';
import 'package:namizo/data/auth/repository.dart';

/// Secure token storage provider.
final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage();
});

/// Authentication repository provider.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(tokenStorageProvider));
});
