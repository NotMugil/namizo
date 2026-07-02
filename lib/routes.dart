import 'package:go_router/go_router.dart';
import 'package:namizo/shell.dart';
import 'package:namizo/screens/home/home.dart';
import 'package:namizo/screens/search/search.dart';
import 'package:namizo/screens/watchlist/watchlist.dart';
import 'package:namizo/screens/schedule/schedule.dart';
import 'package:namizo/screens/schedule/components/new_episodes.dart';
import 'package:namizo/screens/settings/settings.dart';
import 'package:namizo/screens/profile/profile.dart';
import 'package:namizo/screens/profile/components/login.dart';
import 'package:namizo/screens/details/details.dart';
import 'package:namizo/screens/player/player_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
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
  ],
);
