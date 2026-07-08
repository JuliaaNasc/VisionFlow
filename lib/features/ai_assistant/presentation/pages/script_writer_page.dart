import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../content_planning/presentation/pages/teleprompter_page.dart';
import '../../domain/entities/content_format.dart';
import '../providers/script_provider.dart';

/// Roteirista IA: a partir de um formato, tema e tom de voz, gera um
/// roteiro completo dividido em cenas (enquadramento, áudio, iluminação e
/// duração), além de gancho, legenda e CTA prontos para publicar.
class ScriptWriterPage extends ConsumerStatefulWidget {
  const ScriptWriterPage({super.key});

  @override
  ConsumerState<ScriptWriterPage> createState() => _ScriptWriterPageState();
}

class _ScriptWriterPageState extends ConsumerState<ScriptWriterPage> {
  final _topicController = TextEditingController();
  ContentFormat _format = ContentFormat.reels;
  String _tone = 'inspirador';

  static const _tones = ['inspirador', 'divertido', 'profissional', 'emocional'];

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final script = ref.watch(scriptProvider);
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Roteirista IA', style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Descreva o tema e a IA monta o roteiro dividido em cenas.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _topicController,
            decoration: const InputDecoration(
              labelText: 'Sobre o que é o conteúdo?',
              hintText: 'Ex: bastidores de um ensaio fotográfico',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<ContentFormat>(
                  initialValue: _format,
                  decoration: const InputDecoration(labelText: 'Formato'),
                  items: ContentFormat.values
                      .map((f) =>
                          DropdownMenuItem(value: f, child: Text(f.label)))
                      .toList(),
                  onChanged: (v) => setState(() => _format = v!),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _tone,
                  decoration: const InputDecoration(labelText: 'Tom de voz'),
                  items: _tones
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) => setState(() => _tone = v!),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: _topicController.text.trim().isEmpty
                ? null
                : () => ref.read(scriptProvider.notifier).generate(
                      format: _format,
                      topic: _topicController.text.trim(),
                      tone: _tone,
                    ),
            icon: const Icon(Icons.auto_awesome_rounded),
            label: const Text('Gerar roteiro'),
          ),
          const SizedBox(height: AppSpacing.xl),
          if (script != null) ...[
            _ScriptSection(title: 'Gancho', content: script.hook),
            _ScriptSection(title: 'Objetivo', content: script.objective),
            Text('Cenas (${script.totalDurationSeconds}s no total)',
                style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            ...script.scenes.map(
              (scene) => Card(
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cena ${scene.number} · ${scene.durationSeconds}s',
                          style: theme.textTheme.titleSmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(scene.description),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        children: [
                          Chip(label: Text('🎥 ${scene.framing}')),
                          Chip(label: Text('🔊 ${scene.audio}')),
                          Chip(label: Text('💡 ${scene.lighting}')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            _ScriptSection(title: 'Legenda sugerida', content: script.caption),
            _ScriptSection(title: 'CTA', content: script.cta),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      TeleprompterPage(initialText: script.asPrompterText),
                ),
              ),
              icon: const Icon(Icons.videocam_outlined),
              label: const Text('Abrir no teleprompter'),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScriptSection extends StatelessWidget {
  final String title;
  final String content;

  const _ScriptSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(content, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
