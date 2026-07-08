import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../providers/checklist_provider.dart';

/// Checklist de saída: perguntas rápidas para garantir que nenhum
/// equipamento essencial fique para trás antes de uma gravação.
class ChecklistTab extends ConsumerWidget {
  const ChecklistTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(checklistProvider);
    final theme = Theme.of(context);
    final checkedCount = entries.where((e) => e.checked).length;
    final allChecked = checkedCount == entries.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$checkedCount de ${entries.length} itens conferidos',
              style: theme.textTheme.bodyMedium,
            ),
            TextButton.icon(
              onPressed: () => ref.read(checklistProvider.notifier).reset(),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reiniciar'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: entries.isEmpty ? 0 : checkedCount / entries.length,
            minHeight: 6,
            backgroundColor: theme.colorScheme.outline.withValues(alpha: 0.4),
            valueColor: AlwaysStoppedAnimation(
              allChecked ? Colors.green : theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Expanded(
          child: ListView.builder(
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: CheckboxListTile(
                  value: entry.checked,
                  title: Text(entry.label),
                  onChanged: (_) =>
                      ref.read(checklistProvider.notifier).toggle(entry.id),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
