import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/equipment_item.dart';

const _uuid = Uuid();

/// Mantém o inventário de equipamentos em memória.
///
/// Substitua por um `EquipmentRepository` quando o backend for integrado —
/// a interface pública (add/remove) permanece a mesma.
class EquipmentNotifier extends Notifier<List<EquipmentItem>> {
  @override
  List<EquipmentItem> build() => [
        EquipmentItem(
          id: _uuid.v4(),
          name: 'Canon EOS R6 Mark II',
          category: EquipmentCategory.camera,
          value: 15000,
          serialNumber: 'CN-88213',
          condition: 'Ótimo',
        ),
        EquipmentItem(
          id: _uuid.v4(),
          name: 'Lente 35mm f/1.4',
          category: EquipmentCategory.lens,
          value: 6500,
          condition: 'Bom',
        ),
        EquipmentItem(
          id: _uuid.v4(),
          name: 'Microfone lapela sem fio',
          category: EquipmentCategory.microphone,
          value: 1200,
          condition: 'Bom',
        ),
      ];

  void add(EquipmentItem item) => state = [...state, item];

  void remove(String id) =>
      state = state.where((e) => e.id != id).toList();
}

final equipmentProvider =
    NotifierProvider<EquipmentNotifier, List<EquipmentItem>>(
  EquipmentNotifier.new,
);
