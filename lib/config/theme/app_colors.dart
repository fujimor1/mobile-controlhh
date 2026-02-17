// lib/config/theme/app_colors.dart

import 'package:flutter/material.dart';

class AppColors {
  // --- Colores de Marca (E-commerce y Admin) ---
  static const Color primary = Color(0xFF1E3A8A); // Azul corporativo (Confianza)
  static const Color primaryLight = Color(0xFF60A5FA);
  static const Color secondary = Color(0xFF0F172A); // Azul muy oscuro (Textos principales)
  
  // --- Colores Semánticos (Vitales para el Cronómetro Industrial) ---
  static const Color success = Color(0xFF10B981); // Verde (INICIO / REANUDAR)
  static const Color warning = Color(0xFFF59E0B); // Ámbar (PAUSA)
  static const Color error = Color(0xFFEF4444);   // Rojo (FIN / ERROR)
  static const Color info = Color(0xFF3B82F6);    // Azul claro (Pendiente/Info)

  // --- Fondos y Superficies ---
  static const Color background = Color(0xFFF8FAFC); // Gris muy claro (Casi blanco)
  static const Color surface = Colors.white;         // Blanco puro (Tarjetas)
  static const Color disabled = Color(0xFF94A3B8);   // Botones inactivos

  // --- Textos ---
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
}