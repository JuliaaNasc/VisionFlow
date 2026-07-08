/// Constantes de espaçamento, raio e duração de animações usadas em todo o
/// app para manter consistência visual.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

class AppRadius {
  AppRadius._();

  static const double sm = 10;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double pill = 999;
}

class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration splash = Duration(milliseconds: 4200);
}

/// Metadados gerais da aplicação.
class AppInfo {
  AppInfo._();

  static const String name = 'VisionFlow';
  static const String tagline = 'Seu fluxo criativo, do primeiro contato à entrega.';
}
