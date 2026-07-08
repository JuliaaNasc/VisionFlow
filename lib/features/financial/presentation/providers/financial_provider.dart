import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/financial_transaction.dart';

const _uuid = Uuid();

/// Mantém a lista de lançamentos financeiros em memória.
///
/// Quando o backend for integrado, este notifier passa a delegar para um
/// `FinancialRepository` (Firebase/Supabase) em vez de manter o estado
/// apenas em memória — a interface pública (add/remove) não muda.
class FinancialNotifier extends Notifier<List<FinancialTransaction>> {
  @override
  List<FinancialTransaction> build() {
    final now = DateTime.now();
    return [
      FinancialTransaction(
        id: _uuid.v4(),
        description: 'Ensaio fotográfico — Studio Bella Estética',
        type: TransactionType.revenue,
        amount: 1800,
        date: now.subtract(const Duration(days: 3)),
        paymentMethod: PaymentMethod.pix,
      ),
      FinancialTransaction(
        id: _uuid.v4(),
        description: 'Aluguel de lente 35mm',
        type: TransactionType.expense,
        amount: 250,
        date: now.subtract(const Duration(days: 2)),
        paymentMethod: PaymentMethod.creditCard,
      ),
      FinancialTransaction(
        id: _uuid.v4(),
        description: 'Vídeo institucional — Academia PowerFit',
        type: TransactionType.revenue,
        amount: 3200,
        date: now.subtract(const Duration(days: 1)),
        paymentMethod: PaymentMethod.bankTransfer,
      ),
    ];
  }

  void add(FinancialTransaction transaction) {
    state = [transaction, ...state];
  }

  void remove(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

final financialTransactionsProvider =
    NotifierProvider<FinancialNotifier, List<FinancialTransaction>>(
  FinancialNotifier.new,
);

/// Totais derivados (receita, despesa, saldo) — recalculados automaticamente
/// sempre que a lista de lançamentos muda.
class FinancialTotals {
  final double revenue;
  final double expense;

  const FinancialTotals({required this.revenue, required this.expense});

  double get balance => revenue - expense;
}

final financialTotalsProvider = Provider<FinancialTotals>((ref) {
  final transactions = ref.watch(financialTransactionsProvider);
  final revenue = transactions
      .where((t) => t.type == TransactionType.revenue)
      .fold<double>(0, (sum, t) => sum + t.amount);
  final expense = transactions
      .where((t) => t.type == TransactionType.expense)
      .fold<double>(0, (sum, t) => sum + t.amount);
  return FinancialTotals(revenue: revenue, expense: expense);
});
