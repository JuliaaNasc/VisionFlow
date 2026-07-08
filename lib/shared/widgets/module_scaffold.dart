import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Scaffold padrão para as páginas de módulo (título + corpo), garantindo
/// que toda seção do app tenha o mesmo espaçamento e cabeçalho consistente.
class ModuleScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;

  const ModuleScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineMedium),
                if (actions != null) Row(children: actions!),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
