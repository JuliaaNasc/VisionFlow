import '../../domain/entities/agenda_item.dart';
import '../../domain/entities/dashboard_stats.dart';
import '../../domain/entities/project_summary.dart';

/// Fonte de dados temporária do Dashboard, usada enquanto não existe um
/// backend real. Quando a integração (Firebase/Supabase) for implementada,
/// basta substituir o provider que consome esta classe por um
/// `DashboardRepositoryImpl` equivalente — a UI não precisa mudar.
class MockDashboardData {
  static DashboardStats build() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return DashboardStats(
      todayAgenda: [
        AgendaItem(
          id: '1',
          title: 'Reunião de briefing',
          clientName: 'Studio Bella Estética',
          start: today.add(const Duration(hours: 9)),
          end: today.add(const Duration(hours: 10)),
          type: AgendaItemType.meeting,
        ),
        AgendaItem(
          id: '2',
          title: 'Gravação — Reels institucional',
          clientName: 'Restaurante Sabor & Arte',
          start: today.add(const Duration(hours: 13)),
          end: today.add(const Duration(hours: 16)),
          type: AgendaItemType.shooting,
        ),
        AgendaItem(
          id: '3',
          title: 'Entrega de galeria',
          clientName: 'Casamento Ana & Pedro',
          start: today.add(const Duration(hours: 18)),
          end: today.add(const Duration(hours: 18, minutes: 30)),
          type: AgendaItemType.delivery,
        ),
      ],
      ongoingProjects: [
        ProjectSummary(
          id: 'p1',
          name: 'Campanha de lançamento',
          clientName: 'Studio Bella Estética',
          deadline: today.add(const Duration(days: 4)),
          progress: 0.65,
          status: ProjectStatus.onTrack,
        ),
        ProjectSummary(
          id: 'p2',
          name: 'Vídeo institucional',
          clientName: 'Academia PowerFit',
          deadline: today.add(const Duration(days: 2)),
          progress: 0.4,
          status: ProjectStatus.atRisk,
        ),
      ],
      overdueProjects: [
        ProjectSummary(
          id: 'p3',
          name: 'Ensaio de produtos',
          clientName: 'Loja Nova Era',
          deadline: today.subtract(const Duration(days: 1)),
          progress: 0.8,
          status: ProjectStatus.overdue,
        ),
      ],
      pendingTasks: 7,
      weekDeliveries: 4,
      scheduledPosts: 12,
      monthlyRevenue: 18450,
      monthlyGoal: 25000,
      videosProduced: 23,
      photosDelivered: 540,
      averageEditingTime: const Duration(hours: 3, minutes: 20),
      recurringClients: 14,
      newClients: 5,
      averageRating: 4.9,
      financialChart: const [
        ChartPoint('Jan', 12000),
        ChartPoint('Fev', 14500),
        ChartPoint('Mar', 13200),
        ChartPoint('Abr', 16800),
        ChartPoint('Mai', 15900),
        ChartPoint('Jun', 18450),
      ],
      productivityChart: const [
        ChartPoint('Seg', 3),
        ChartPoint('Ter', 5),
        ChartPoint('Qua', 4),
        ChartPoint('Qui', 6),
        ChartPoint('Sex', 7),
        ChartPoint('Sáb', 2),
        ChartPoint('Dom', 1),
      ],
      growthChart: const [
        ChartPoint('Jan', 4),
        ChartPoint('Fev', 6),
        ChartPoint('Mar', 5),
        ChartPoint('Abr', 8),
        ChartPoint('Mai', 9),
        ChartPoint('Jun', 12),
      ],
    );
  }
}
