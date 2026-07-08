/// Uma cena de um roteiro gerado, com todos os elementos técnicos que a
/// profissional precisa saber antes de gravar.
class ScriptScene {
  final int number;
  final String description;
  final String framing;
  final String audio;
  final String lighting;
  final int durationSeconds;

  const ScriptScene({
    required this.number,
    required this.description,
    required this.framing,
    required this.audio,
    required this.lighting,
    required this.durationSeconds,
  });
}

/// Roteiro completo gerado pela IA (hoje via [ScriptGenerator], amanhã por
/// um motor de IA real), pronto para uso no teleprompter ou na gravação.
class GeneratedScript {
  final String hook;
  final String objective;
  final List<ScriptScene> scenes;
  final String caption;
  final String cta;

  const GeneratedScript({
    required this.hook,
    required this.objective,
    required this.scenes,
    required this.caption,
    required this.cta,
  });

  int get totalDurationSeconds =>
      scenes.fold(0, (sum, s) => sum + s.durationSeconds);

  /// Texto corrido do roteiro, pronto para colar no teleprompter.
  String get asPrompterText {
    final buffer = StringBuffer()..writeln(hook)..writeln();
    for (final scene in scenes) {
      buffer.writeln(scene.description);
      buffer.writeln();
    }
    buffer.writeln(cta);
    return buffer.toString().trim();
  }
}
