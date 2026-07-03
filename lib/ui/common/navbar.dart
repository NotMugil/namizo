import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:namizo/theme/theme.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class AppNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppNavBar({
    super.key,
    required this.navigationShell,
  });

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0D0F14),
        border: Border(top: BorderSide(color: Color(0x1FFFFFFF))),
      ),
      child: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: _onTap,
        backgroundColor: NamizoTheme.background,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: NamizoTheme.primary,
        unselectedItemColor: NamizoTheme.textSecondary,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIconsRegular.house),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIconsRegular.magnifyingGlass),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIconsRegular.bookmarkSimple),
            label: 'Watchlist',
          ),
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIconsRegular.calendarBlank),
            label: 'Schedule',
          ),
        ],
      ),
    );
  }
}
