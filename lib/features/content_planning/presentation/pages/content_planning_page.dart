import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';
import 'teleprompter_page.dart';

/// Planejamento de conteúdo: calendário mensal/semanal/diário, Kanban e
/// lista, com IA de conteúdo para legendas, hashtags e roteiros. O
/// teleprompter para gravação já está disponível a partir daqui.
class ContentPlanningPage extends StatelessWidget {
  const ContentPlanningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      title: 'Conteúdo',
      actions: [
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const TeleprompterPage()),
          ),
          icon: const Icon(Icons.videocam_outlined),
          label: const Text('Teleprompter'),
        ),
        const SizedBox(width: AppSpacing.sm),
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
