// lib/config/theme/app_typography.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  // Usamos Inter o Roboto por ser extremadamente legibles para números e interfaces.
  static TextTheme get textTheme {
    return GoogleFonts.interTextTheme().copyWith(
      // Títulos principales (ej. Nombres de Productos o Pantallas)
      displayLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      // Subtítulos (ej. Categorías, Nombres de Trabajadores)
      titleLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      // Texto de cuerpo estándar (ej. Descripciones)
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
      ),
      // Texto secundario (ej. Fechas, Roles)
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.textSecondary,
      ),
    );
  }

  // --- Estilo Especial para el CRONÓMETRO INDUSTRIAL (Feature 6) ---
  // Este estilo no va en el theme general, lo exportamos para usarlo directo en el Widget del reloj.
  static TextStyle get digitalTimerStyle => GoogleFonts.robotoMono(
    fontSize: 64,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
    letterSpacing: 2.0, // Espaciado para que los números no salten
  );
}