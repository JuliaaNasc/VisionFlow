import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_constants.dart';
import '../providers/financial_provider.dart';

/// Cartões de resumo financeiro (receitas, despesas e saldo do período).
class SummaryCards extends StatelessWidget {
  final FinancialTotals totals;

  const SummaryCards({super.key, required this.totals});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final isWide = MediaQuery.sizeOf(context).width >= 700;

    final cards = [
      _SummaryCard(
        icon: Icons.arrow_downward_rounded,
        color: Colors.green,
        label: 'Receitas',
        value: currency.format(totals.revenue),
      ),
      _SummaryCard(
        icon: Icons.arrow_upward_rounded,
        color: Colors.red,
        label: 'Despesas',
        value: currency.format(totals.expense),
      ),
      _SummaryCard(
        icon: Icons.account_balance_wallet_outlined,
        color: Theme.of(context).colorScheme.primary,
        label: 'Saldo',
        value: currency.format(totals.balance),
      ),
    ];

    if (isWide) {
      return Row(
        children: cards
            .map((c) => Expanded(child: c))
            .expand((w) => [w, const SizedBox(width: AppSpacing.md)])
            .toList()
          ..removeLast(),
      );
    }

    return Column(
      children: cards
          .expand((w) => [w, const SizedBox(height: AppSpacing.md)])
          .toList()
        ..removeLast(),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _SummaryCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(value, style: theme.textTheme.titleMedium),
                  Text(label, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
