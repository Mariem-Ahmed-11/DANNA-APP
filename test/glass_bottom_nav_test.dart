import 'package:danna_app/core/widgets/glass_bottom_nav.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigation displays the supplied Danna logo asset', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: CustomBottomNavigationBar(
            currentIndex: 0,
            onTap: (_) {},
            items: const <NavItemData>[
              NavItemData(
                label: 'Home',
                icon: Icons.home_outlined,
                selectedIcon: Icons.home_rounded,
                iconAsset: 'assets/images/danna_logo.png',
              ),
              NavItemData(
                label: 'Search',
                icon: Icons.search_rounded,
                selectedIcon: Icons.search_rounded,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/danna_logo.png',
      ),
      findsOneWidget,
    );
  });
}
