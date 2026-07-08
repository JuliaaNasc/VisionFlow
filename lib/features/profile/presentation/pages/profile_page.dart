import 'package:flutter/material.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/module_scaffold.dart';

/// Perfil profissional: foto, biografia, portfólio, redes sociais,
/// especialidades e avaliações recebidas.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleScaffold(
      title: 'Perfil',
      body: EmptyState(
        icon: Icons.person_outline_rounded,
        title: 'Complete seu perfil profissional',
        message:
            'Adicione foto, biografia, portfólio e especialidades para\ndeixar seu perfil pronto para futuras integrações públicas.',
      ),
    );
  }
}
