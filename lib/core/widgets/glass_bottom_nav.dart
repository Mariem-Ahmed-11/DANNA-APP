import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';

class NavItemData {
  const NavItemData({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.iconAsset,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String? iconAsset;
}

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavItemData> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final duration = AppMotion.effective(context, AppMotion.standard);

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: AppSpacing.navigationBottomGap),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.navigationMaxWidth,
            ),
            child: SizedBox(
              height: AppSpacing.navigationBarHeight,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: reduceMotion ? 0 : 22,
                    sigmaY: reduceMotion ? 0 : 22,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                      boxShadow: AppDecorations.floatingShadow,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Row(
                      children: <Widget>[
                        for (var index = 0; index < items.length; index++)
                          Expanded(
                            child: _NavItem(
                              data: items[index],
                              selected: index == currentIndex,
                              duration: duration,
                              onTap: () => onTap(index),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.selected,
    required this.duration,
    required this.onTap,
  });

  final NavItemData data;
  final bool selected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = selected
        ? AppColors.primary
        : AppColors.navy.withValues(alpha: 0.62);
    final labelColor = selected
        ? AppColors.primary
        : AppColors.navy.withValues(alpha: 0.68);

    return Semantics(
      selected: selected,
      button: true,
      label: data.label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: 24,
                  child: AnimatedSwitcher(
                    duration: duration,
                    switchInCurve: Curves.easeOutBack,
                    switchOutCurve: Curves.easeIn,
                    child: data.iconAsset == null
                        ? Icon(
                            selected ? data.selectedIcon : data.icon,
                            key: ValueKey<bool>(selected),
                            size: 22,
                            color: iconColor,
                          )
                        : Image.asset(
                            data.iconAsset!,
                            key: ValueKey<String>(data.iconAsset!),
                            width: 23,
                            height: 23,
                            fit: BoxFit.contain,
                          ),
                  ),
                ),
                const SizedBox(height: 3),
                SizedBox(
                  height: 16,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: AnimatedDefaultTextStyle(
                      duration: duration,
                      style:
                          (theme.textTheme.labelSmall ??
                                  const TextStyle(fontSize: 10.5))
                              .copyWith(
                                color: labelColor,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                fontSize: 10.5,
                                height: 1,
                                letterSpacing:
                                    Directionality.of(context) ==
                                        TextDirection.rtl
                                    ? 0
                                    : null,
                              ),
                      child: Text(data.label, maxLines: 1),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
