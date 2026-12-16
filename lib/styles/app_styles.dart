import 'package:flutter/material.dart';

class AppStyles {
  // 1. COLORES DE MARCA (Estructura)
  static const Color primary = Color(0xFFE5A93C); // Amarillo mostaza
  static const Color secondary = Color(0xFFE05A6D); // Coral
  static const Color tertiary = Color(0xFF4DB6AC); // Turquesa
  static const Color quaternary = Color(0xFF64B5F6); // Azul

  // 2. COLORES NEUTROS (Fondo y Textos)
  static const Color background = Color(0xFF121417);
  static const Color surface = Color(0xFF1E2126);
  static const Color textStrong = Colors.white;
  static const Color textRegular = Color(0xFFB0B0B0);
  static const Color textLight = Color(0xFF757575);

  // 3. COLORES PARA CARDS DE ÁNIMOS
  static const Color amorColor = Color(0xFFE05A6D); // Coral
  static const Color desamorColor = Color(0xFF64B5F6); // Azul
  static const Color pasionColor = Color(0xFFE5A93C); // Amarillo mostaza
  static const Color calmaColor = Color(0xFF4DB6AC); // Turquesa

  // 4. ESPACIADOS
  static const Widget smallSeparator = SizedBox(height: 8, width: 8);
  static const Widget mediumSeparator = SizedBox(height: 16, width: 16);
  static const Widget bigSeparator = SizedBox(height: 24, width: 24);

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 12,
  );

  // 5. TEXTOS
  static const TextStyle titleLarge = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: textStrong,
  );
  static const TextStyle titleMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: textStrong,
  );
  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    color: textStrong,
    height: 1.5,
  );
  static const TextStyle subtitle = TextStyle(fontSize: 12, color: textLight);
}
