import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/providers/theme_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);
  runApp(const ProviderScope(child: VisionFlowApp()));
}

/// Widget raiz do VisionFlow.
///
/// Liga o roteamento (go_router), o tema Material 3 (claro/escuro) e o
/// gerenciamento de estado global (Riverpod) que serve toda a árvore de
/// módulos definida em `lib/features`.
class VisionFlowApp extends ConsumerWidget {
  const VisionFlowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: AppInfo.name,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      // Interpola as cores suavemente ao alternar claro/escuro em vez de
      // trocar de forma seca.
      themeAnimationDuration: AppDurations.medium,
      themeAnimationCurve: Curves.easeInOut,
      routerConfig: router,
    );
  }
}
