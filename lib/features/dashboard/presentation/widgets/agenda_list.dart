import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/agenda_item.dart';

/// Lista compacta dos compromissos do dia, exibida no Dashboard.
class AgendaList extends StatelessWidget {
  final List<AgendaItem> items;

  const AgendaList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Text('Nenhum compromisso para hoje. Aproveite para planejar!'),
      );
    }

    return Column(
      children: items
          .map((item) => _AgendaTile(item: item))
          .expand((tile) => [tile, const SizedBox(height: AppSpacing.sm)])
          .toList()
        ..removeLast(),
    );
  }
}

class _AgendaTile extends StatelessWidget {
  final AgendaItem item;

  const _AgendaTile({required this.item});

  IconData get _icon {
    switch (item.type) {
      case AgendaItemType.meeting:
        return Icons.groups_rounded;
      case AgendaItemType.shooting:
        return Icons.videocam_rounded;
      case AgendaItemType.delivery:
        return Icons.local_shipping_rounded;
      case AgendaItemType.editing:
        return Icons.movie_filter_rounded;
      case AgendaItemType.call:
        return Icons.call_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timeFormat = DateFormat.Hm();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(_icon, size: 18, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: theme.textTheme.titleSmall),
                Text(item.clientName, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          Text(
            '${timeFormat.format(item.start)} - ${timeFormat.format(item.end)}',
            style: theme.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}
