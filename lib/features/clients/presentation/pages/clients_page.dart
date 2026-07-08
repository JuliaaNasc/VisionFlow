import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/animated_state_switcher.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';
import '../providers/clients_provider.dart';
import '../widgets/client_card.dart';
import 'new_client_wizard_page.dart';

/// CRM de clientes: cadastro com briefing inteligente e histórico de
/// relacionamento. A entidade [Client] cobre todo o ciclo, do contato à
/// entrega, pronta para integração futura com backend.
class ClientsPage extends ConsumerWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clients = ref.watch(clientsProvider);

    return ModuleScaffold(
      title: 'Clientes',
      actions: [
        FilledButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const NewClientWizardPage()),
          ),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Novo cliente'),
        ),
      ],
      body: AnimatedStateSwitcher(
        stateKey: clients.isEmpty,
        child: clients.isEmpty
            ? const EmptyState(
                icon: Icons.groups_outlined,
                title: 'Nenhum cliente cadastrado ainda',
                message:
                    'Cadastre seu primeiro cliente para começar o briefing\ninteligente e gerar uma estratégia sob medida.',
              )
            : ListView.builder(
                itemCount: clients.length,
                itemBuilder: (context, index) {
                  final client = clients[index];
                  return ClientCard(
                    client: client,
                    onEdit: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            NewClientWizardPage(existingClient: client),
                      ),
                    ),
                    onDelete: () =>
                        ref.read(clientsProvider.notifier).remove(client.id),
                  );
                },
              ),
      ),
    );
  }
}
