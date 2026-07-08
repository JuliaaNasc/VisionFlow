import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../shared/widgets/responsive_two_column.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/agenda_list.dart';
import '../widgets/goal_progress_card.dart';
import '../widgets/productivity_chart.dart';
import '../widgets/project_list.dart';
import '../widgets/revenue_chart.dart';

/// Painel principal do VisionFlow.
///
/// Reúne, num único lugar, tudo que a profissional precisa ver ao abrir o
/// app: agenda do dia, projetos em andamento/atrasados, indicadores de
/// produção e gráficos financeiros e de produtividade.
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(dashboardStatsProvider);
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final dateLabel =
        DateFormat("EEEE, d 'de' MMMM", 'pt_BR').format(DateTime.now());

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Olá 👋', style: theme.textTheme.headlineMedium),
                      Text(
                        _capitalize(dateLabel),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  IconButton.filledTonal(
                    onPressed: () =>
                        ref.read(themeModeProvider.notifier).toggle(),
                    icon: const Icon(Icons.brightness_6_outlined),
                    tooltip: 'Alternar tema',
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Grade de indicadores (KPIs) rápidos.
                  GridView.count(
                    crossAxisCount: isWide ? 5 : 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: AppSpacing.md,
                    crossAxisSpacing: AppSpacing.md,
                    childAspectRatio: 1.3,
                    children: [
                      StatCard(
                        icon: Icons.pending_actions_rounded,
                        value: '${stats.pendingTasks}',
                        label: 'Pendências',
                      ),
                      StatCard(
                        icon: Icons.local_shipping_outlined,
                        value: '${stats.weekDeliveries}',
                        label: 'Entregas da semana',
                      ),
                      StatCard(
                        icon: Icons.calendar_today_outlined,
                        value: '${stats.scheduledPosts}',
                        label: 'Posts agendados',
                      ),
                      StatCard(
                        icon: Icons.videocam_outlined,
                        value: '${stats.videosProduced}',
                        label: 'Vídeos produzidos',
                        trend: 8,
                      ),
                      StatCard(
                        icon: Icons.photo_camera_outlined,
                        value: '${stats.photosDelivered}',
                        label: 'Fotos entregues',
                        trend: 12,
                      ),
                      StatCard(
                        icon: Icons.timer_outlined,
                        value:
                            '${stats.averageEditingTime.inHours}h${stats.averageEditingTime.inMinutes % 60}m',
                        label: 'Tempo médio de edição',
                      ),
                      StatCard(
                        icon: Icons.repeat_rounded,
                        value: '${stats.recurringClients}',
                        label: 'Clientes recorrentes',
                      ),
                      StatCard(
                        icon: Icons.person_add_alt_outlined,
                        value: '${stats.newClients}',
                        label: 'Novos clientes',
                        trend: 20,
                      ),
                      StatCard(
                        icon: Icons.star_outline_rounded,
                        value: stats.averageRating.toStringAsFixed(1),
                        label: 'Avaliação média',
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Meta do mês + gráfico financeiro.
                  ResponsiveTwoColumn(
                    isWide: isWide,
                    firstFlex: 2,
                    first: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Financeiro'),
                        const SizedBox(height: AppSpacing.md),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            child: SizedBox(
                              height: 220,
                              child: RevenueChart(data: stats.financialChart),
                            ),
                          ),
                        ),
                      ],
                    ),
                    second: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Meta'),
                        const SizedBox(height: AppSpacing.md),
                        GoalProgressCard(
                          current: stats.monthlyRevenue,
                          goal: stats.monthlyGoal,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Agenda do dia + Projetos.
                  ResponsiveTwoColumn(
                    isWide: isWide,
                    first: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeader(
                          title: 'Agenda de hoje',
                          actionLabel: 'Ver tudo',
                          onAction: () {},
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AgendaList(items: stats.todayAgenda),
                      ],
                    ),
                    second: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeader(
                          title: 'Projetos em andamento',
                          actionLabel: 'Ver tudo',
                          onAction: () {},
                        ),
                        const SizedBox(height: AppSpacing.md),
                        ProjectList(projects: stats.ongoingProjects),
                        if (stats.overdueProjects.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.lg),
                          const SectionHeader(title: 'Projetos atrasados'),
                          const SizedBox(height: AppSpacing.md),
                          ProjectList(projects: stats.overdueProjects),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Produtividade semanal.
                  const SectionHeader(title: 'Produtividade da semana'),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: SizedBox(
                        height: 200,
                        child: ProductivityChart(data: stats.productivityChart),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String text) =>
      text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
}
