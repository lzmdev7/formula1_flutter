import 'package:flutter/material.dart';

class AppTheme {
  // Colores principales
  static const Color primaryColor = Color(0xFF3498db); // Azul suave
  static const Color secondaryColor = Color(0xFF2ecc71); // Verde fresco
  static const Color accentColor = Color(0xFFe74c3c); // Rojo para acentos
  
  // Colores de fondo
  static const Color backgroundColor = Color(0xFFf8f9fa); // Blanco grisáceo muy suave
  static const Color surfaceColor = Color(0xFFFFFFFF); // Blanco puro para superficies
  static const Color cardColor = Color(0xFFFFFFFF); // Blanco para tarjetas
  
  // Colores de texto
  static const Color textPrimary = Color(0xFF2c3e50); // Azul oscuro casi negro
  static const Color textSecondary = Color(0xFF7f8c8d); // Gris medio
  static const Color textLight = Color(0xFF95a5a6); // Gris claro
  
  // Colores de estado
  static const Color successColor = Color(0xFF27ae60); // Verde éxito
  static const Color warningColor = Color(0xFFf39c12); // Naranja advertencia
  static const Color errorColor = Color(0xFFe74c3c); // Rojo error
  static const Color infoColor = Color(0xFF3498db); // Azul info
  
  // Colores para estados de carrera
  static const Color raceCompleted = Color(0xFF27ae60); // Verde
  static const Color raceCurrent = Color(0xFFf39c12); // Naranja
  static const Color raceUpcoming = Color(0xFF3498db); // Azul
  
  // Gradientes
  static LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, Color(0xFF2980b9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient secondaryGradient = LinearGradient(
    colors: [secondaryColor, Color(0xFF27ae60)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Tema claro (predeterminado)
  static ThemeData lightTheme = ThemeData(
    // Colores básicos
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: surfaceColor,
      background: backgroundColor,
      error: errorColor,
    ),
    
    // Scaffold
    scaffoldBackgroundColor: backgroundColor,
    
    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceColor,
      foregroundColor: textPrimary,
      elevation: 2,
      shadowColor: Colors.black12,
      centerTitle: true,
      iconTheme: IconThemeData(color: primaryColor),
      titleTextStyle: TextStyle(
        color: textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    
    // Botones
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontWeight: FontWeight.w500),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
        textStyle: const TextStyle(fontWeight: FontWeight.w500),
      ),
    ),
    
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: primaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    
    // Tarjetas
    cardTheme: CardTheme(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    
    // Inputs
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFdfe6e9)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFdfe6e9)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.all(16),
    ),
    
    // Iconos
    iconTheme: const IconThemeData(color: primaryColor),
    
    // Tipografía
    fontFamily: 'Roboto',
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: textPrimary,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textPrimary,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: textSecondary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: textLight,
      ),
    ),
    
    // Navigation Bar
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surfaceColor,
      selectedItemColor: primaryColor,
      unselectedItemColor: textLight,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),
    
    // ListTile
    listTileTheme: const ListTileThemeData(
      tileColor: surfaceColor,
      iconColor: primaryColor,
      textColor: textPrimary,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    
    // Divider
    dividerTheme: const DividerThemeData(
      color: Color(0xFFdfe6e9),
      thickness: 1,
      space: 0,
    ),
    
    // Progress Indicators
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryColor,
      linearTrackColor: Color(0xFFdfe6e9),
    ),
    
    // Usar Material 3
    useMaterial3: true,
  );
  
  // Tema oscuro (opcional)
  static ThemeData darkTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Color(0xFF2c3e50),
      background: Color(0xFF1a252f),
      error: errorColor,
    ),
    scaffoldBackgroundColor: const Color(0xFF1a252f),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2c3e50),
      foregroundColor: Colors.white,
    ),
    cardTheme: CardTheme(
      color: const Color(0xFF2c3e50),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    useMaterial3: true,
  );
  
  // Métodos de ayuda
  static TextStyle get raceTitleStyle => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );
  
  static TextStyle get circuitInfoStyle => const TextStyle(
    fontSize: 14,
    color: textSecondary,
  );
  
  static TextStyle get driverNameStyle => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: textPrimary,
  );
  
  static TextStyle get teamNameStyle => const TextStyle(
    fontSize: 14,
    color: textSecondary,
    fontStyle: FontStyle.italic,
  );
  
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: cardColor,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  );
  
  static BoxDecoration raceStatusDecoration(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'completed':
        color = raceCompleted;
        break;
      case 'current':
        color = raceCurrent;
        break;
      case 'upcoming':
      default:
        color = raceUpcoming;
    }
    
    return BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: color, width: 1),
    );
  }
}