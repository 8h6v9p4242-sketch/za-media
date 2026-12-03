import 'package:flutter/material.dart';

class ZaBrand {
  static const Color red = Color(0xFFEA2630);
  static const Color ink = Color(0xFF14161C);
  static const Color paper = Color(0xFFF6F7FA);
  static const Color muted = Color(0xFF6B7280);
  static const Color night = Color(0xFF15171C);
  static const String mark = 'assets/icon/mark.png';
}

ThemeData zaTheme(Brightness b) {
  final bool dark = b == Brightness.dark;
  final ColorScheme s = ColorScheme(
    brightness: b,
    primary: ZaBrand.red,
    onPrimary: Colors.white,
    secondary: const Color(0xFFBE1B26),
    onSecondary: Colors.white,
    error: const Color(0xFFB3261E),
    onError: Colors.white,
    surface: dark ? ZaBrand.night : ZaBrand.paper,
    onSurface: dark ? const Color(0xFFEDEFF3) : ZaBrand.ink,
  );
  final ThemeData base = ThemeData(useMaterial3: true, colorScheme: s);
  return base.copyWith(
    scaffoldBackgroundColor: s.surface,
    textTheme: base.textTheme
        .apply(bodyColor: s.onSurface, displayColor: s.onSurface),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: dark ? const Color(0xFF2A2E37) : ZaBrand.ink,
      contentTextStyle:
          const TextStyle(color: Colors.white, fontSize: 15, height: 1.35),
    ),
  );
}
