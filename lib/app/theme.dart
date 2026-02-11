import 'package:flutter/material.dart';
import 'colors.dart';

ThemeData senaLightTheme() {
  // Fondo blanco, textos en verde oscuro (tu #052e16)
  const bg = Colors.white;
  const text = SenaColors.bgDark; // #052e16
  const surface = Color(0xFFF2F6F3); // verde muy suave (tipo “card light”)

  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: bg,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: SenaColors.primary,
      brightness: Brightness.light,
      primary: SenaColors.primary,
      secondary: SenaColors.accentBlue,
      surface: surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: bg,
      foregroundColor: text,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: text),
      bodyLarge: TextStyle(color: text),
      titleLarge: TextStyle(color: text),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: SenaColors.primary, width: 2),
      ),
      labelStyle: const TextStyle(color: SenaColors.bgDark),
      hintStyle: const TextStyle(color: Colors.black54),
    ),
  );
}

ThemeData senaDarkTheme() {
  // Tu modo oscuro actual
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: SenaColors.bgDark,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: SenaColors.primary,
      brightness: Brightness.dark,
      primary: SenaColors.primary,
      secondary: SenaColors.accentBlue,
      surface: SenaColors.surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: SenaColors.bgDark,
      foregroundColor: SenaColors.textOnDark,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: SenaColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: SenaColors.primary, width: 2),
      ),
      labelStyle: const TextStyle(color: SenaColors.mutedText),
      hintStyle: const TextStyle(color: SenaColors.mutedText),
    ),
  );
}
