import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/animated_state_switcher.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';
import '../providers/financial_provider.dart';
import '../widgets/add_transaction_dialog.dart';
import '../widgets/summary_cards.dart';
import '../widgets/transaction_tile.dart';

/// Controle financeiro: receitas, despesas e saldo, com lançamentos
/// mantidos localmente por [FinancialNotifier]. A entidade
/// [FinancialTransaction] já está pronta para integração futura com um
/// backend real.
class FinancialPage extends ConsumerWidget {
  const FinancialPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(financialTransactionsProvider);
    final totals = ref.watch(financialTotalsProvider);

    return ModuleScaffold(
      title: 'Financeiro',
      actions: [
        FilledButton.icon(
          onPressed: () async {
            final transaction = await showDialog(
              context: context,
              builder: (_) => const AddTransactionDialog(),
            );
            if (transaction != null) {
              ref.read(financialTransactionsProvider.notifier).add(transaction);
            }
          },
          icon: const Icon(Icons.add_rounded),
          label: const Text('Novo lançamento'),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SummaryCards(totals: totals),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: AnimatedStateSwitcher(
              stateKey: transactions.isEmpty,
              child: transactions.isEmpty
                  ? const EmptyState(
                      icon: Icons.payments_outlined,
                      title: 'Nenhum lançamento registrado',
                      message:
                          'Registre receitas e despesas para acompanhar seu\nfluxo de caixa em tempo real.',
                    )
                  : ListView.builder(
                      itemCount: transactions.length,
                      itemBuilder: (context, index) => TransactionTile(
                        transaction: transactions[index],
                        onDelete: () => ref
                            .read(financialTransactionsProvider.notifier)
                            .remove(transactions[index].id),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
