// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

abstract final class AppMotion {
  static const Duration instant = Duration(milliseconds: 80);
  static const Duration micro = Duration(milliseconds: 160);
  static const Duration standard = Duration(milliseconds: 280);
  static const Duration emphasized = Duration(milliseconds: 380);
  static const Duration splash = Duration(milliseconds: 1500);

  static const Curve enterCurve = Curves.easeOutCubic;
  static const Curve moveCurve = Curves.easeInOutCubic;
  static const Curve pressCurve = Curves.easeOut;

  static Duration effective(BuildContext context, Duration motion) {
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return reduceMotion ? Duration.zero : motion;
  }

  static PageRouteBuilder<T> fadeThrough<T>({required Widget page}) {
    return PageRouteBuilder<T>(
      transitionDuration: standard,
      reverseTransitionDuration: standard,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        final fade = CurvedAnimation(parent: animation, curve: enterCurve);
        return FadeTransition(opacity: fade, child: child);
      },
    );
  }

  static PageRouteBuilder<T> slideAndFade<T>({required Widget page}) {
    return PageRouteBuilder<T>(
      transitionDuration: standard,
      reverseTransitionDuration: emphasized,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(parent: animation, curve: enterCurve);
        final offset = Tween<Offset>(
          begin: const Offset(0.035, 0),
          end: Offset.zero,
        ).animate(curved);
        return SlideTransition(
          position: offset,
          child: FadeTransition(opacity: curved, child: child),
        );
      },
    );
  }
}
