// ignore: deprecated_member_use
import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF0F766E);
  static const Color primaryDeep = Color(0xFF115E59);
  static const Color primarySoft = Color(0xFFCCFBF1);
  static const Color primaryMint = Color(0xFF5EEAD4);

  static const Color navy = Color(0xFF0B2545);
  static const Color navyLight = Color(0xFF1D4E6F);
  static const Color navySoft = Color(0xFFDBE7F5);

  static const Color accent = Color(0xFF06B6D4);
  static const Color accentSoft = Color(0xFFCFFAFE);

  static const Color success = Color(0xFF15803D);
  static const Color successSoft = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFD97706);
  static const Color warningSoft = Color(0xFFFEF3C7);
  static const Color danger = Color(0xFFDC2626);
  static const Color dangerSoft = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF2563EB);
  static const Color infoSoft = Color(0xFFDBEAFE);

  static const Color gray50 = Color(0xFFF8FAFC);
  static const Color gray100 = Color(0xFFF1F5F9);
  static const Color gray200 = Color(0xFFE2E8F0);
  static const Color gray300 = Color(0xFFCBD5E1);
  static const Color gray400 = Color(0xFF94A3B8);
  static const Color gray500 = Color(0xFF64748B);
  static const Color gray600 = Color(0xFF475569);
  static const Color gray700 = Color(0xFF334155);
  static const Color gray800 = Color(0xFF1E293B);
  static const Color gray900 = Color(0xFF0F172A);

  static const Color surface = Colors.white;
  static const Color surfaceMuted = gray50;
  static const Color background = Color(0xFFF4F7FA);
  static const Color darkSurface = Color(0xFF10253F);
  static const Color darkBackground = Color(0xFF08182B);

  static const Color border = gray200;
  static const Color onPrimary = Colors.white;
  static const Color onSurface = gray900;
  static const Color onSurfaceMuted = gray600;

  static const Color statusPending = warning;
  static const Color statusInfo = info;
  static const Color statusAccepted = success;
  static const Color statusRejected = danger;
  static const Color statusCancelled = danger;
  static const Color statusCompleted = primary;

  static const MaterialColor tealSwatch = MaterialColor(0xFF0F766E, <int, Color>{
    50: Color(0xFFE6FFFA),
    100: primarySoft,
    200: Color(0xFF99F6E4),
    300: primaryMint,
    400: Color(0xFF2DD4BF),
    500: Color(0xFF14B8A6),
    600: primary,
    700: Color(0xFF0D9488),
    800: primaryDeep,
    900: Color(0xFF134E4A),
  });

  static ColorScheme get lightColorScheme => ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primarySoft,
        onPrimaryContainer: primaryDeep,
        secondary: navy,
        onSecondary: Colors.white,
        secondaryContainer: navySoft,
        onSecondaryContainer: navy,
        tertiary: accent,
        onTertiary: navy,
        tertiaryContainer: accentSoft,
        onTertiaryContainer: navy,
        error: danger,
        onError: Colors.white,
        surface: surface,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceMuted,
        outline: gray400,
        outlineVariant: gray200,
        shadow: gray900,
        scrim: gray900,
        inverseSurface: gray800,
        onInverseSurface: gray50,
        inversePrimary: primaryMint,
        surfaceTint: primary,
      );

  static ColorScheme get darkColorScheme => ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.dark,
        primary: primaryMint,
        onPrimary: Color(0xFF042F2E),
        primaryContainer: primaryDeep,
        onPrimaryContainer: primarySoft,
        secondary: Color(0xFF93C5FD),
        onSecondary: navy,
        secondaryContainer: navyLight,
        onSecondaryContainer: Colors.white,
        tertiary: accent,
        onTertiary: navy,
        tertiaryContainer: Color(0xFF164E63),
        onTertiaryContainer: Colors.white,
        error: Color(0xFFF87171),
        onError: Color(0xFF450A0A),
        surface: darkSurface,
        onSurface: gray50,
        onSurfaceVariant: gray400,
        outline: gray600,
        outlineVariant: gray700,
        shadow: Colors.black,
        scrim: Colors.black,
        inverseSurface: gray100,
        onInverseSurface: gray900,
        inversePrimary: primary,
        surfaceTint: primaryMint,
      );
}
