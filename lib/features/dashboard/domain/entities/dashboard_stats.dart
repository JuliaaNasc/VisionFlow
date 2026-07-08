import 'agenda_item.dart';
import 'project_summary.dart';

/// Um único ponto de dado usado nos gráficos do Dashboard (financeiro,
/// produtividade e crescimento).
class ChartPoint {
  final String label;
  final double value;

  const ChartPoint(this.label, this.value);
}

/// Agregado com todos os dados exibidos no painel principal do VisionFlow.
///
/// Enquanto não há backend, é preenchido por [MockDashboardData]; a
/// interface é a mesma que um futuro `DashboardRepository` retornaria.
class DashboardStats {
  final List<AgendaItem> todayAgenda;
  final List<ProjectSummary> ongoingProjects;
  final List<ProjectSummary> overdueProjects;

  final int pendingTasks;
  final int weekDeliveries;
  final int scheduledPosts;

  final double monthlyRevenue;
  final double monthlyGoal;

  final int videosProduced;
  final int photosDelivered;
  final Duration averageEditingTime;

  final int recurringClients;
  final int newClients;
  final double averageRating;

  final List<ChartPoint> financialChart;
  final List<ChartPoint> productivityChart;
  final List<ChartPoint> growthChart;

  const DashboardStats({
    required this.todayAgenda,
    required this.ongoingProjects,
    required this.overdueProjects,
    required this.pendingTasks,
    required this.weekDeliveries,
    required this.scheduledPosts,
    required this.monthlyRevenue,
    required this.monthlyGoal,
    required this.videosProduced,
    required this.photosDelivered,
    required this.averageEditingTime,
    required this.recurringClients,
    required this.newClients,
    required this.averageRating,
    required this.financialChart,
    required this.productivityChart,
    required this.growthChart,
  });

  double get goalProgress =>
      monthlyGoal == 0 ? 0 : (monthlyRevenue / monthlyGoal).clamp(0, 1);
}
