import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/client.dart';

/// Cartão de um cliente na listagem do CRM, com atalho para ver a
/// estratégia gerada pelo briefing inteligente e ações de editar/excluir.
class ClientCard extends StatelessWidget {
  final Client client;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ClientCard({
    super.key,
    required this.client,
    required this.onEdit,
    required this.onDelete,
  });

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Excluir cliente'),
        content: Text(
          'Tem certeza que deseja excluir "${client.name}"? Essa ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirmed == true) onDelete();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        contentPadding: const EdgeInsets.all(AppSpacing.md),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
          child: Text(
            client.name.isNotEmpty ? client.name[0].toUpperCase() : '?',
            style: TextStyle(color: theme.colorScheme.primary),
          ),
        ),
        title: Text(client.name, style: theme.textTheme.titleSmall),
        subtitle: Text(client.company ?? 'Sem empresa cadastrada'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (client.generatedStrategy != null)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.xs),
                child: Icon(Icons.auto_awesome_rounded,
                    color: theme.colorScheme.primary, size: 20),
              ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded),
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'delete') _confirmDelete(context);
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'edit',
                  child: ListTile(
                    leading: Icon(Icons.edit_outlined),
                    title: Text('Editar'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: ListTile(
                    leading: Icon(Icons.delete_outline_rounded),
                    title: Text('Excluir'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
        onTap: client.generatedStrategy == null
            ? null
            : () => showDialog(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: Text('Estratégia — ${client.name}'),
                    content: SingleChildScrollView(
                      child: Text(client.generatedStrategy!),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        child: const Text('Fechar'),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
