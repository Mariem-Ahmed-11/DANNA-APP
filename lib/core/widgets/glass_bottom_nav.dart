// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'glass_container.dart';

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

/// Floating, iOS-inspired glass navigation used on every main tab.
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
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: GlassContainer(
          radius: 30,
          blur: 18,
          color: isDark
              ? AppColors.darkSurface.withValues(alpha: 0.84)
              : Colors.white.withValues(alpha: 0.9),
          borderColor: isDark
              ? Colors.white.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.96),
          child: SizedBox(
            height: 72,
            child: Row(
              children: <Widget>[
                for (var index = 0; index < items.length; index++)
                  Expanded(
                    child: _NavItem(
                      data: items[index],
                      selected: index == currentIndex,
                      onTap: () => onTap(index),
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

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  final NavItemData data;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final duration = Duration(milliseconds: reduceMotion ? 0 : 220);

    return Semantics(
      selected: selected,
      button: true,
      label: data.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              width: 46,
              height: 34,
              decoration: BoxDecoration(
                color: selected
                    ? theme.colorScheme.primary.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                border: selected
                    ? Border.all(
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.12,
                        ),
                      )
                    : null,
              ),
              child: AnimatedSwitcher(
                duration: duration,
                child: data.iconAsset == null
                    ? Icon(
                        selected ? data.selectedIcon : data.icon,
                        key: ValueKey<bool>(selected),
                        size: selected ? 23 : 21,
                        color: selected
                            ? theme.colorScheme.primary
                            : (isDark ? Colors.white : AppColors.navy)
                                  .withValues(alpha: 0.68),
                      )
                    : Image.asset(
                        data.iconAsset!,
                        key: ValueKey<String>(data.iconAsset!),
                        width: 25,
                        height: 25,
                        fit: BoxFit.contain,
                      ),
              ),
            ),
            const SizedBox(height: 3),
            SizedBox(
              height: 14,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedDefaultTextStyle(
                  duration: duration,
                  style:
                      (theme.textTheme.labelSmall ??
                              const TextStyle(fontSize: 11))
                          .copyWith(
                            color: selected
                                ? theme.colorScheme.primary
                                : (isDark ? Colors.white : AppColors.navy)
                                      .withValues(alpha: 0.68),
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w600,
                            fontSize: 10.5,
                            height: 1,
                          ),
                  child: Text(data.label, maxLines: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
