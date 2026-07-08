import 'package:flutter/material.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';

/// Biblioteca de recursos: LUTs, presets, áudios, templates, contratos e
/// documentos reutilizáveis entre projetos.
class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      title: 'Biblioteca',
      actions: [
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.upload_file_rounded),
          label: const Text('Adicionar'),
        ),
      ],
      body: const EmptyState(
        icon: Icons.perm_media_outlined,
        title: 'Sua biblioteca está vazia',
        message:
            'Guarde LUTs, presets, áudios, templates e contratos aqui\npara reutilizar rapidamente em qualquer projeto.',
      ),
    );
  }
}
