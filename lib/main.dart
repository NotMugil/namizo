import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:media_kit/media_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:namizo/core/cache.dart';
import 'package:namizo/models/cache/cache_entry.dart';
import 'package:namizo/providers/services.dart';
import 'package:namizo/providers/settings.dart';
import 'package:namizo/providers/update.dart';
import 'package:namizo/providers/watchlist.dart';
import 'package:namizo/app/router/router.dart';
import 'package:namizo/services/cloudflare_bypass_service.dart';
import 'package:namizo/services/episodes.dart';
import 'package:namizo/services/watchlist.dart';
import 'package:namizo/theme/font_family.dart';
import 'package:namizo/theme/theme.dart';
import 'package:namizo/ui/common/cloudflare_bypass_widget.dart';
import 'package:namizo/ui/design_system/update_dialog.dart';
import 'package:namizo/di/database.dart';
import 'package:namizo/di/services.dart';
import 'package:namizo/cache/database.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await _initHive();

  final db = AppDatabase();
  final watchlistService = WatchlistService(db.entriesDao);
  await watchlistService.init();

  final cacheService = CacheService();
  await cacheService.init();

  final sharedPreferences = await SharedPreferences.getInstance();

  await EpisodeCheckService.init();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        watchlistServiceProvider.overrideWithValue(watchlistService),
        cacheServiceProvider.overrideWithValue(cacheService),
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: const NamizoApp(),
    ),
  );

  FlutterNativeSplash.remove();
}

Future<void> _initHive() async {
  await Hive.initFlutter();
  Hive.registerAdapter(CacheEntryAdapter());
}

class NamizoApp extends ConsumerStatefulWidget {
  const NamizoApp({super.key});

  @override
  ConsumerState<NamizoApp> createState() => _NamizoAppState();
}

class _NamizoAppState extends ConsumerState<NamizoApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForUpdate();
      ref.read(cloudflareBypassProvider).init();
      ref.read(syncServiceProvider);
    });
  }

  Future<void> _checkForUpdate() async {
    final disabled = ref.read(updateReminderDisabledProvider);
    if (disabled) return;

    final update = await ref.read(updateCheckProvider.future);
    if (update == null || !update.isUpdateAvailable) return;
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => UpdateDialog(update: update),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final darkTheme = NamizoTheme.darkTheme(fontFamily: AppFontFamily.geist);

    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Namizo',
      theme: darkTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Stack(
          children: [
            if (child != null) child,
            const Positioned.fill(
              child: CloudflareBypassWidget(),
            ),
          ],
        );
      },
    );
  }
}
