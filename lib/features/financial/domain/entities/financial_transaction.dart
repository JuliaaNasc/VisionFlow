/// Tipo de lançamento financeiro.
enum TransactionType { revenue, expense }

/// Forma de pagamento de um lançamento.
enum PaymentMethod { pix, creditCard, debitCard, cash, bankTransfer }

/// Um lançamento financeiro (receita ou despesa) vinculado, opcionalmente,
/// a um cliente ou projeto — base para os gráficos e relatórios do módulo
/// Financeiro.
class FinancialTransaction {
  final String id;
  final String description;
  final TransactionType type;
  final double amount;
  final DateTime date;
  final PaymentMethod paymentMethod;
  final int installments;
  final String? clientId;
  final String? projectId;

  const FinancialTransaction({
    required this.id,
    required this.description,
    required this.type,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    this.installments = 1,
    this.clientId,
    this.projectId,
  });

  factory FinancialTransaction.fromJson(Map<String, dynamic> json) =>
      FinancialTransaction(
        id: json['id'] as String,
        description: json['description'] as String,
        type: TransactionType.values.firstWhere((e) => e.name == json['type']),
        amount: (json['amount'] as num).toDouble(),
        date: DateTime.parse(json['date'] as String),
        paymentMethod: PaymentMethod.values
            .firstWhere((e) => e.name == json['paymentMethod']),
        installments: json['installments'] as int? ?? 1,
        clientId: json['clientId'] as String?,
        projectId: json['projectId'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'type': type.name,
        'amount': amount,
        'date': date.toIso8601String(),
        'paymentMethod': paymentMethod.name,
        'installments': installments,
        'clientId': clientId,
        'projectId': projectId,
      };
}
