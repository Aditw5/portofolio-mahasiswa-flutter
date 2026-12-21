import 'package:flutter/material.dart';

const ink = Color(0xFF101522);
const muted = Color(0xFF505A6F);
const accent = Color(0xFF284FBC);
const pale = Color(0xFFF0F3F9);
const edge = Color(0xFFE1E5ED);
const title = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.w800,
  letterSpacing: -.85,
  height: 1.25,
  color: ink,
);
const emphasis = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w800,
  letterSpacing: -.35,
  color: ink,
);
const body = TextStyle(
  fontSize: 14,
  height: 1.6,
  fontWeight: FontWeight.w500,
  color: muted,
);
const kicker = TextStyle(
  fontSize: 11,
  fontWeight: FontWeight.w800,
  letterSpacing: 1.4,
  color: accent,
);
final portfolioTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Manrope',
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.fromSeed(
    seedColor: accent,
  ).copyWith(primary: accent, surface: Colors.white, onSurface: ink),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: ink,
      fontSize: 18,
      fontFamily: 'Manrope',
      fontWeight: FontWeight.w800,
    ),
  ),
  dividerTheme: const DividerThemeData(color: edge, thickness: 1, space: 1),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: ink,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(
        fontFamily: 'Manrope',
        fontWeight: FontWeight.w700,
        fontSize: 14,
      ),
    ),
  ),
);

double gutter(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  return width > 1000
      ? (width - 960) / 2
      : width < 380
      ? 16
      : 24;
}

EdgeInsets pageInsets(BuildContext context) =>
    EdgeInsets.fromLTRB(gutter(context), 20, gutter(context), 32);
