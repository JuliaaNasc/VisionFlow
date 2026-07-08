import 'package:flutter/material.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';

/// Planejamento de conteúdo: calendário mensal/semanal/diário, Kanban e
/// lista, com IA de conteúdo para legendas, hashtags e roteiros. O
/// teleprompter agora tem seção própria na navegação.
class ContentPlanningPage extends StatelessWidget {
  const ContentPlanningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      title: 'Conteúdo',
      actions: [
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add_rounded),
          label: const Text('Agendar post'),
        ),
      ],
      body: const EmptyState(
        icon: Icons.calendar_month_outlined,
        title: 'Seu calendário de conteúdo está vazio',
        message:
            'Planeje posts, reels e stories em um calendário visual\ncom apoio da IA para legendas, hashtags e roteiros.',
      ),
    );
  }
}
