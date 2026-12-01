// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// DANNA brand palette.
///
/// Deep navy anchors typography and navigation, teal and cyan carry the
/// calming clinical accent, and soft gold adds a warm human touch.
abstract final class AppColors {
  static const Color primary = Color(0xFF078B8B);
  static const Color primaryDeep = Color(0xFF056B6B);
  static const Color primarySoft = Color(0xFFE1F5F5);
  static const Color primaryMint = Color(0xFF7EDBDB);

  static const Color navy = Color(0xFF102F50);
  static const Color navyLight = Color(0xFF1B4A72);
  static const Color navySoft = Color(0xFFE4EEF8);

  static const Color accent = Color(0xFF58C7D5);
  static const Color accentSoft = Color(0xFFE7F8FB);

  static const Color gold = Color(0xFFF4C66A);
  static const Color goldSoft = Color(0xFFFDF4E1);

  static const Color success = Color(0xFF1F9D6B);
  static const Color successSoft = Color(0xFFE5F7EF);
  static const Color warning = Color(0xFFD98A1F);
  static const Color warningSoft = Color(0xFFFDF2DF);
  static const Color danger = Color(0xFFD94A4A);
  static const Color dangerSoft = Color(0xFFFDECEC);
  static const Color info = Color(0xFF2F7EC4);
  static const Color infoSoft = Color(0xFFE8F2FC);

  static const Color gray50 = Color(0xFFF7FAFC);
  static const Color gray100 = Color(0xFFF0F5F8);
  static const Color gray200 = Color(0xFFE3EDF3);
  static const Color gray300 = Color(0xFFCBD9E3);
  static const Color gray400 = Color(0xFFA3B6C4);
  static const Color gray500 = Color(0xFF71879A);
  static const Color gray600 = Color(0xFF576D80);
  static const Color gray700 = Color(0xFF3E5568);
  static const Color gray800 = Color(0xFF273E52);
  static const Color gray900 = Color(0xFF102F50);

  static const Color surface = Colors.white;
  static const Color surfaceMuted = Color(0xFFF0F7FA);
  static const Color background = Color(0xFFF5FAFC);
  static const Color darkSurface = Color(0xFF132E48);
  static const Color darkBackground = Color(0xFF0A1C2D);

  static const Color border = Color(0xFFE4EEF4);
  static const Color onPrimary = Colors.white;
  static const Color onSurface = navy;
  static const Color onSurfaceMuted = Color(0xFF61778A);

  static const Color statusPending = warning;
  static const Color statusInfo = info;
  static const Color statusAccepted = success;
  static const Color statusRejected = danger;
  static const Color statusCancelled = danger;
  static const Color statusCompleted = primary;

  static const LinearGradient tealGradient = LinearGradient(
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
    colors: <Color>[Color(0xFF078B8B), Color(0xFF43BFCB)],
  );

  static const LinearGradient deepGradient = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: <Color>[Color(0xFF102F50), Color(0xFF0A6C78), Color(0xFF58C7D5)],
  );

  static const LinearGradient softHeroGradient = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: <Color>[Color(0xFFF5FAFC), Color(0xFFE2F5F8), Color(0xFFD5EFF4)],
  );

  static const MaterialColor tealSwatch = MaterialColor(
    0xFF078B8B,
    <int, Color>{
      50: Color(0xFFEAF8F8),
      100: primarySoft,
      200: Color(0xFFBEEBEB),
      300: primaryMint,
      400: Color(0xFF4FC4C4),
      500: Color(0xFF1BA3A3),
      600: primary,
      700: primaryDeep,
      800: Color(0xFF045454),
      900: Color(0xFF033F3F),
    },
  );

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
    outlineVariant: border,
    shadow: navy,
    scrim: navy,
    inverseSurface: navy,
    onInverseSurface: gray50,
    inversePrimary: primaryMint,
    surfaceTint: primary,
  );

  static ColorScheme get darkColorScheme => ColorScheme.fromSeed(
    seedColor: primary,
    brightness: Brightness.dark,
    primary: primaryMint,
    onPrimary: Color(0xFF033F3F),
    primaryContainer: primaryDeep,
    onPrimaryContainer: primarySoft,
    secondary: Color(0xFF9CC8F0),
    onSecondary: navy,
    secondaryContainer: navyLight,
    onSecondaryContainer: Colors.white,
    tertiary: accent,
    onTertiary: navy,
    tertiaryContainer: Color(0xFF164E63),
    onTertiaryContainer: Colors.white,
    error: Color(0xFFF08A8A),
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
