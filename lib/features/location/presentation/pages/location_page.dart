import 'package:flutter/material.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';

/// Locais favoritos para gravação, clima e IA de luz (melhor horário,
/// golden hour/blue hour) baseada em localização.
class LocationPage extends StatelessWidget {
  const LocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleScaffold(
      title: 'Localização',
      body: EmptyState(
        icon: Icons.location_on_outlined,
        title: 'Nenhum local salvo',
        message:
            'Salve locais de gravação favoritos e receba sugestões de\nhorário ideal de luz (golden hour e blue hour) para cada um.',
      ),
    );
  }
}
