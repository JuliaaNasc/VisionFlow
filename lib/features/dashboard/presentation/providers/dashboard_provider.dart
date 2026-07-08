import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/mock/mock_dashboard_data.dart';
import '../../domain/entities/dashboard_stats.dart';

/// Expõe os dados do Dashboard para a UI.
///
/// Hoje aponta para [MockDashboardData]; futuramente passará a chamar um
/// `DashboardRepository` (interface a ser definida em `domain/repositories`)
/// que buscará os dados reais do backend.
final dashboardStatsProvider = Provider<DashboardStats>((ref) {
  return MockDashboardData.build();
});
