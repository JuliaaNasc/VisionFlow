import 'package:flutter/material.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';

/// Gestão de projetos, do briefing à entrega, com checklist automático por
/// tipo de projeto. A entidade [Project] já está modelada em
/// `domain/entities/project.dart`, pronta para Kanban/lista/calendário.
class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      title: 'Projetos',
      actions: [
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add_rounded),
          label: const Text('Novo projeto'),
        ),
      ],
      body: const EmptyState(
        icon: Icons.folder_open_outlined,
        title: 'Nenhum projeto em andamento',
        message:
            'Crie um projeto e deixe o VisionFlow montar o checklist certo\npara o tipo de trabalho — ensaio, casamento, evento e mais.',
      ),
    );
  }
}
