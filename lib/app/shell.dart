// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/glass_bottom_nav.dart';
import '../l10n/generated/app_localizations.dart';

/// Persistent main navigation. The five primary tabs mirror the product
/// structure while secondary flows (bookings, messages, settings) open as
/// focused full-screen routes.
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
                    label: l10n.navExplore,
                    icon: Icons.search_rounded,
                    selectedIcon: Icons.search_rounded,
                  ),
                  NavItemData(
                    label: l10n.navCommunity,
                    icon: Icons.groups_outlined,
                    selectedIcon: Icons.groups_rounded,
                  ),
                  NavItemData(
                    label: l10n.navStore,
                    icon: Icons.shopping_bag_outlined,
                    selectedIcon: Icons.shopping_bag_rounded,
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
