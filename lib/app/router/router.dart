import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/application/auth/provider.dart';
import 'routes.dart';
import 'guards.dart';

/// Provider that exposes the GoRouter configuration and reactively updates
/// when authentication state changes.
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authSessionProvider);

  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      return authRedirectGuard(state, authState.valueOrNull);
    },
    routes: appRoutes,
  );
});
