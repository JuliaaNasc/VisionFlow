import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/checklist_entry.dart';

const _uuid = Uuid();

/// Checklist padrão exibido antes de sair para uma gravação, garantindo que
/// nenhum item essencial seja esquecido.
class ChecklistNotifier extends Notifier<List<ChecklistEntry>> {
  static const _defaultLabels = [
    'Levou câmera?',
    'Levou bateria (carregada)?',
    'Levou cartão de memória?',
    'Levou lente(s)?',
    'Levou microfone?',
    'Levou tripé?',
    'Levou iluminação?',
    'Levou carregador?',
  ];

  @override
  List<ChecklistEntry> build() =>
      _defaultLabels.map((l) => ChecklistEntry(id: _uuid.v4(), label: l)).toList();

  void toggle(String id) {
    state = [
      for (final entry in state)
        if (entry.id == id) entry.copyWith(checked: !entry.checked) else entry,
    ];
  }

  void reset() {
    state = state.map((e) => e.copyWith(checked: false)).toList();
  }
}

final checklistProvider =
    NotifierProvider<ChecklistNotifier, List<ChecklistEntry>>(
  ChecklistNotifier.new,
);
