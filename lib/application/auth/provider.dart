import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/domain/auth/session.dart';
import 'package:namizo/di/repositories.dart';

/// StreamProvider that watches the authentication session from secure storage.
final authSessionProvider = StreamProvider<AuthSession?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.watchSession();
});

/// Helper provider that computes whether the user is currently authenticated.
final isAuthenticatedProvider = Provider<bool>((ref) {
  final sessionAsync = ref.watch(authSessionProvider);
  return sessionAsync.valueOrNull != null;
});
