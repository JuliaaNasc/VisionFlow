import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/animated_state_switcher.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';
import '../providers/equipment_provider.dart';
import '../widgets/add_equipment_dialog.dart';
import '../widgets/checklist_tab.dart';
import '../widgets/equipment_tile.dart';

/// Inventário de equipamentos e checklist de saída, para nunca esquecer um
/// item importante antes de sair para uma gravação.
class EquipmentPage extends ConsumerStatefulWidget {
  const EquipmentPage({super.key});

  @override
  ConsumerState<EquipmentPage> createState() => _EquipmentPageState();
}

class _EquipmentPageState extends ConsumerState<EquipmentPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final equipment = ref.watch(equipmentProvider);

    return ModuleScaffold(
      title: 'Equipamentos',
      actions: [
        if (_tabController.index == 0)
          FilledButton.icon(
            onPressed: () async {
              final item = await showDialog(
                context: context,
                builder: (_) => const AddEquipmentDialog(),
              );
              if (item != null) {
                ref.read(equipmentProvider.notifier).add(item);
              }
            },
            icon: const Icon(Icons.add_rounded),
            label: const Text('Novo equipamento'),
          ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            onTap: (_) => setState(() {}),
            tabs: const [
              Tab(text: 'Meus equipamentos'),
              Tab(text: 'Checklist de saída'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                AnimatedStateSwitcher(
                  stateKey: equipment.isEmpty,
                  child: equipment.isEmpty
                      ? const EmptyState(
                          icon: Icons.camera_alt_outlined,
                          title: 'Nenhum equipamento cadastrado',
                          message:
                              'Cadastre suas câmeras, lentes e acessórios para\ncontrolar manutenção e garantia.',
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(top: 16),
                          itemCount: equipment.length,
                          itemBuilder: (context, index) => EquipmentTile(
                            item: equipment[index],
                            onDelete: () => ref
                                .read(equipmentProvider.notifier)
                                .remove(equipment[index].id),
                          ),
                        ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: ChecklistTab(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
