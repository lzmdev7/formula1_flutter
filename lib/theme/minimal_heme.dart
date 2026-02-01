import 'package:flutter/material.dart';

class MinimalTheme {
  // Paleta minimalista en escala de grises con toques de color
  static const Color primaryColor = Color(0xFF555555); // Gris medio
  static const Color secondaryColor = Color(0xFF888888); // Gris claro
  static const Color accentColor = Color(0xFF4CAF50); // Verde discreto
  
  static const Color backgroundColor = Color(0xFFFAFAFA); // Blanco muy suave
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFFFFFFF);
  
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  
  static ThemeData get theme => ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceColor,
      foregroundColor: textPrimary,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardTheme(
      color: cardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFEEEEEE), width: 1),
      ),
    ),
    useMaterial3: true,
  );
}