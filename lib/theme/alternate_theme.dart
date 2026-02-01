
import 'package:flutter/material.dart';

class AlternateTheme {
  // Paleta de colores púrpura/rosa suave
  static const Color primaryColor = Color(0xFF9b59b6); // Púrpura
  static const Color secondaryColor = Color(0xFFe84393); // Rosa
  static const Color accentColor = Color(0xFF00cec9); // Turquesa
  
  // Colores de fondo claros
  static const Color backgroundColor = Color(0xFFf5f6fa); // Blanco grisáceo
  static const Color surfaceColor = Color(0xFFFFFFFF); // Blanco
  static const Color cardColor = Color(0xFFFFFFFF);
  
  // Texto
  static const Color textPrimary = Color(0xFF2d3436); // Casi negro
  static const Color textSecondary = Color(0xFF636e72); // Gris
  static const Color textLight = Color(0xFFb2bec3); // Gris claro
  
  static ThemeData get theme => ThemeData(
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: surfaceColor,
      background: backgroundColor,
    ),
    scaffoldBackgroundColor: backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceColor,
      foregroundColor: textPrimary,
      elevation: 1,
      centerTitle: true,
    ),
    cardTheme: CardTheme(
      color: cardColor,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    useMaterial3: true,
  );
}