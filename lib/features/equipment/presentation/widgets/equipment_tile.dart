import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/equipment_item.dart';

/// Uma linha da lista de equipamentos do inventário.
class EquipmentTile extends StatelessWidget {
  final EquipmentItem item;
  final VoidCallback onDelete;

  const EquipmentTile({super.key, required this.item, required this.onDelete});

  IconData get _icon {
    switch (item.category) {
      case EquipmentCategory.camera:
        return Icons.camera_alt_outlined;
      case EquipmentCategory.lens:
        return Icons.camera_rounded;
      case EquipmentCategory.microphone:
        return Icons.mic_none_rounded;
      case EquipmentCategory.drone:
        return Icons.flight_outlined;
      case EquipmentCategory.tripod:
        return Icons.height_rounded;
      case EquipmentCategory.light:
        return Icons.light_mode_outlined;
      case EquipmentCategory.battery:
        return Icons.battery_full_rounded;
      case EquipmentCategory.sdCard:
        return Icons.sd_card_outlined;
      case EquipmentCategory.charger:
        return Icons.power_outlined;
      case EquipmentCategory.laptop:
        return Icons.laptop_mac_outlined;
      case EquipmentCategory.storage:
        return Icons.storage_rounded;
      case EquipmentCategory.bag:
        return Icons.work_outline_rounded;
      case EquipmentCategory.other:
        return Icons.inventory_2_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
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
            child: Icon(_icon, size: 20, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: theme.textTheme.titleSmall),
                Text(
                  '${item.category.label} · ${item.condition}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (item.value != null)
            Text(currency.format(item.value), style: theme.textTheme.titleSmall),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}
