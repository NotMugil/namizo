  import 'package:flutter/material.dart';
  import 'package:go_router/go_router.dart';
  import 'package:namizo/widgets/navbar.dart';
  import 'package:namizo/widgets/cloudflare_bypass_widget.dart';

  class MainShellScreen extends StatelessWidget {
    final StatefulNavigationShell navigationShell;

    const MainShellScreen({
      super.key,
      required this.navigationShell,
    });

    @override
    Widget build(BuildContext context) {
      return PopScope(
        canPop: navigationShell.currentIndex == 0,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop && navigationShell.currentIndex != 0) {
            navigationShell.goBranch(0);
          }
        },
        child: Scaffold(
          body: Stack(
            children: [
              navigationShell,
              const Positioned.fill(
                child: CloudflareBypassWidget(),
              ),
            ],
          ),
          bottomNavigationBar: AppNavBar(
            navigationShell: navigationShell,
          ),
        ),
      );
    }
  }
  