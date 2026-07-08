import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/script_generator.dart';
import '../../domain/entities/content_format.dart';
import '../../domain/entities/generated_script.dart';

/// Mantém o último roteiro gerado pelo roteirista IA.
class ScriptNotifier extends Notifier<GeneratedScript?> {
  @override
  GeneratedScript? build() => null;

  void generate({
    required ContentFormat format,
    required String topic,
    required String tone,
  }) {
    state = ScriptGenerator.generate(format: format, topic: topic, tone: tone);
  }

  void clear() => state = null;
}

final scriptProvider =
    NotifierProvider<ScriptNotifier, GeneratedScript?>(ScriptNotifier.new);
