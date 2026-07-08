import 'package:flutter/material.dart';

/// Paleta de cores centralizada do VisionFlow.
///
/// Inspirada em Apple / Linear / Arc Browser: tons neutros profundos com um
/// acento em gradiente (índigo → ciano) usado com moderação para destacar
/// ações e dados importantes.
class AppColors {
  AppColors._();

  // Acento de marca
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryLight = Color(0xFF8B7CF6);
  static const Color secondary = Color(0xFF00D2D3);
  static const Color tertiary = Color(0xFFFF6B9D);

  // Superfícies — tema escuro (padrão do app)
  static const Color darkBackground = Color(0xFF0A0A0F);
  static const Color darkSurface = Color(0xFF141419);
  static const Color darkSurfaceElevated = Color(0xFF1C1C24);
  static const Color darkBorder = Color(0xFF2A2A34);

  // Superfícies — tema claro
  static const Color lightBackground = Color(0xFFF7F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFF0F0F5);
  static const Color lightBorder = Color(0xFFE4E4EC);

  // Texto
  static const Color darkTextPrimary = Color(0xFFF5F5F7);
  static const Color darkTextSecondary = Color(0xFF9A9AA5);
  static const Color lightTextPrimary = Color(0xFF13131A);
  static const Color lightTextSecondary = Color(0xFF6B6B76);

  // Semânticas
  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFF5A623);
  static const Color danger = Color(0xFFFF5C5C);
  static const Color info = Color(0xFF4A9EFF);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient warmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, tertiary],
  );
}
