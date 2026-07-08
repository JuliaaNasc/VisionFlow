import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/project_summary.dart';

/// Lista compacta de projetos (em andamento ou atrasados) exibida no
/// Dashboard, com barra de progresso e prazo.
class ProjectList extends StatelessWidget {
  final List<ProjectSummary> projects;
  final String emptyMessage;

  const ProjectList({
    super.key,
    required this.projects,
    this.emptyMessage = 'Nenhum projeto por aqui.',
  });

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Text(emptyMessage),
      );
    }

    return Column(
      children: projects
          .map((p) => _ProjectTile(project: p))
          .expand((tile) => [tile, const SizedBox(height: AppSpacing.sm)])
          .toList()
        ..removeLast(),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  final ProjectSummary project;

  const _ProjectTile({required this.project});

  Color _statusColor(BuildContext context) {
    switch (project.status) {
      case ProjectStatus.onTrack:
        return Colors.green;
      case ProjectStatus.atRisk:
        return Colors.orange;
      case ProjectStatus.overdue:
        return Theme.of(context).colorScheme.error;
      case ProjectStatus.delivered:
        return Theme.of(context).colorScheme.primary;
    }
  }

  String get _statusLabel {
    switch (project.status) {
      case ProjectStatus.onTrack:
        return 'Em dia';
      case ProjectStatus.atRisk:
        return 'Em risco';
      case ProjectStatus.overdue:
        return 'Atrasado';
      case ProjectStatus.delivered:
        return 'Entregue';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _statusColor(context);
    final dateFormat = DateFormat('dd/MM');

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(project.name, style: theme.textTheme.titleSmall),
                    Text(project.clientName, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  _statusLabel,
                  style: theme.textTheme.labelSmall?.copyWith(color: color),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: project.progress,
              minHeight: 6,
              backgroundColor: theme.colorScheme.outline.withValues(alpha: 0.4),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Prazo: ${dateFormat.format(project.deadline)}',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
