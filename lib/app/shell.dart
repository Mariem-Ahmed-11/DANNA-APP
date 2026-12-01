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
      body: navigationShell,
      bottomNavigationBar: keyboardOpen
          ? null
          : CustomBottomNavigationBar(
              currentIndex: navigationShell.currentIndex,
              onTap: _onTap,
              items: <NavItemData>[
                NavItemData(
                  label: l10n.navHome,
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home_rounded,
                  iconAsset: 'assets/images/danna_logo.png',
                ),
                NavItemData(
                  label: l10n.navExplore,
                  icon: Icons.search_rounded,
                  selectedIcon: Icons.search_rounded,
                ),
                NavItemData(
                  label: l10n.navNearby,
                  icon: Icons.location_searching_rounded,
                  selectedIcon: Icons.location_on_rounded,
                ),
                NavItemData(
                  label: l10n.navSaved,
                  icon: Icons.favorite_border_rounded,
                  selectedIcon: Icons.favorite_rounded,
                ),
                NavItemData(
                  label: l10n.navProfile,
                  icon: Icons.person_outline_rounded,
                  selectedIcon: Icons.person_rounded,
                ),
              ],
            ),
    );
  }
}
