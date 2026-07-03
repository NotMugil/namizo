import 'package:go_router/go_router.dart';
import 'package:namizo/ui/screens/shell/screen.dart';
import 'package:namizo/ui/screens/home/screen.dart';
import 'package:namizo/ui/screens/search/screen.dart';
import 'package:namizo/ui/screens/watchlist/screen.dart';
import 'package:namizo/ui/screens/schedule/screen.dart';
import 'package:namizo/ui/screens/schedule/widgets/new_episodes.dart';
import 'package:namizo/ui/screens/settings/screen.dart';
import 'package:namizo/ui/screens/profile/screen.dart';
import 'package:namizo/ui/screens/profile/widgets/login.dart';
import 'package:namizo/ui/screens/details/screen.dart';
import 'package:namizo/ui/screens/player/screen.dart';

/// List of all application routes.
final List<RouteBase> appRoutes = [
  GoRoute(path: '/', redirect: (_, __) => '/home'),

  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        MainShellScreen(navigationShell: navigationShell),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/search',
            builder: (context, state) => SearchScreen(
              initialQuery: state.uri.queryParameters['q'],
              initialFeedKey: state.uri.queryParameters['feed'],
            ),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/watchlist',
            builder: (context, state) => const WatchlistScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: '/calendar',
            builder: (context, state) => const ScheduleScreen(),
          ),
        ],
      ),
    ],
  ),

  GoRoute(
    path: '/profile',
    builder: (context, state) => const ProfileScreen(),
  ),

  GoRoute(
    path: '/notifications',
    builder: (context, state) => const NotificationsScreen(),
  ),

  GoRoute(
    path: '/settings',
    builder: (context, state) => const SettingsScreen(),
  ),

  GoRoute(
    path: '/anilist-login',
    builder: (context, state) => const AniListLoginScreen(),
  ),

  GoRoute(
    path: '/media/:id',
    builder: (context, state) {
      final id = int.parse(state.pathParameters['id']!);
      final mediaType = state.uri.queryParameters['type'];

      return MediaDetailScreen(
        mediaId: id,
        mediaType: mediaType,
      );
    },
  ),

  GoRoute(
    path: '/player/:id',
    builder: (context, state) {
      final id = int.parse(state.pathParameters['id']!);
      final season = int.parse(state.uri.queryParameters['season'] ?? '1');
      final episode = int.parse(state.uri.queryParameters['episode'] ?? '1');
      final mediaType = state.uri.queryParameters['type'];

      return PlayerScreen(
        mediaId: id,
        season: season,
        episode: episode,
        mediaType: mediaType,
      );
    },
  ),
];
