import 'package:go_router/go_router.dart';
import 'package:namizo/domain/auth/session.dart';

/// Authentication guard for routing logic.
/// Returns a redirect path string if validation fails, or null to proceed.
String? authRedirectGuard(GoRouterState state, AuthSession? session) {
  final isAuthenticated = session != null;
  final loggingIn = state.uri.path == '/anilist-login';

  // Watchlist and Profile routes require authentication
  final requiresAuth = state.uri.path == '/watchlist' || state.uri.path == '/profile';

  if (requiresAuth && !isAuthenticated) {
    return '/anilist-login';
  }

  if (loggingIn && isAuthenticated) {
    return '/profile';
  }

  return null;
}
