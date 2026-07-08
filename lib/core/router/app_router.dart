import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/clients/presentation/pages/clients_page.dart';
import '../../features/projects/presentation/pages/projects_page.dart';
import '../../features/content_planning/presentation/pages/content_planning_page.dart';
import '../../features/content_planning/presentation/pages/teleprompter_page.dart';
import '../../features/ai_assistant/presentation/pages/ai_assistant_page.dart';
import '../../features/financial/presentation/pages/financial_page.dart';
import '../../features/equipment/presentation/pages/equipment_page.dart';
import '../../features/location/presentation/pages/location_page.dart';
import '../../features/library/presentation/pages/library_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../shared/widgets/app_shell.dart';

/// Provider do [GoRouter] da aplicação, permitindo que rotas futuras acessem
/// outros providers (ex.: guardas de autenticação) quando o backend chegar.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => SplashPage(
          onFinished: () => context.go('/dashboard'),
        ),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(
            currentPath: state.uri.toString(),
            onNavigate: (path) => context.go(path),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardPage(),
          ),
          GoRoute(
            path: '/clients',
            builder: (context, state) => const ClientsPage(),
          ),
          GoRoute(
            path: '/projects',
            builder: (context, state) => const ProjectsPage(),
          ),
          GoRoute(
            path: '/content',
            builder: (context, state) => const ContentPlanningPage(),
          ),
          GoRoute(
            path: '/teleprompter',
            builder: (context, state) => const TeleprompterPage(),
          ),
          GoRoute(
            path: '/ai-assistant',
            builder: (context, state) => const AiAssistantPage(),
          ),
          GoRoute(
            path: '/financial',
            builder: (context, state) => const FinancialPage(),
          ),
          GoRoute(
            path: '/equipment',
            builder: (context, state) => const EquipmentPage(),
          ),
          GoRoute(
            path: '/location',
            builder: (context, state) => const LocationPage(),
          ),
          GoRoute(
            path: '/library',
            builder: (context, state) => const LibraryPage(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfilePage(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
});
