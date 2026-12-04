// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/glass_bottom_nav.dart';
import '../l10n/generated/app_localizations.dart';

/// Persistent main navigation. The four primary tabs mirror the product
/// structure while focused flows (hospitals, store, bookings, messages,
/// settings) open as full-screen routes above the shell.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return Scaffold(
      extendBody: true,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          navigationShell,
          if (!keyboardOpen)
            Align(
              alignment: Alignment.bottomCenter,
              child: CustomBottomNavigationBar(
                currentIndex: navigationShell.currentIndex,
                onTap: _onTap,
                items: <NavItemData>[
                  NavItemData(
                    label: l10n.navHome,
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home_rounded,
                  ),
                  NavItemData(
                    label: l10n.navCommunity,
                    icon: Icons.groups_outlined,
                    selectedIcon: Icons.groups_rounded,
                  ),
                  NavItemData(
                    label: l10n.navExplore,
                    icon: Icons.explore_outlined,
                    selectedIcon: Icons.explore_rounded,
                  ),
                  NavItemData(
                    label: l10n.navProfile,
                    icon: Icons.person_outline_rounded,
                    selectedIcon: Icons.person_rounded,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
