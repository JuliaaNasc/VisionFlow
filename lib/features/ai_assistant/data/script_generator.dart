import '../domain/entities/content_format.dart';
import '../domain/entities/generated_script.dart';

/// Gera um roteiro estruturado (gancho, cenas, legenda e CTA) a partir do
/// tipo de conteúdo, objetivo e tom de voz informados.
///
/// Hoje usa templates determinísticos locais; é o ponto de extensão exato
/// para plugar um motor de IA real no futuro — a assinatura já é a que um
/// serviço de geração de roteiros usaria.
class ScriptGenerator {
  static GeneratedScript generate({
    required ContentFormat format,
    required String topic,
    required String tone,
  }) {
    final totalDuration = format.defaultDurationSeconds;
    final sceneCount = format == ContentFormat.youtube ? 5 : 3;
    final perScene = (totalDuration / sceneCount).round();

    final scenes = <ScriptScene>[
      ScriptScene(
        number: 1,
        description:
            'Abertura de impacto sobre "$topic" — mostre o resultado final ou '
            'faça uma pergunta direta para prender a atenção nos 3 primeiros segundos.',
        framing: 'Close-up, câmera na altura dos olhos',
        audio: 'Voz em tom $tone + trilha instrumental leve',
        lighting: 'Luz frontal suave (softbox ou janela com difusor)',
        durationSeconds: perScene,
      ),
      ScriptScene(
        number: 2,
        description:
            'Desenvolvimento: explique o problema que "$topic" resolve e mostre '
            'o processo/bastidores, reforçando autoridade.',
        framing: 'Plano médio, variação com detalhes em close',
        audio: 'Voz em tom $tone, cortes secos entre falas',
        lighting: 'Luz lateral para dar profundidade',
        durationSeconds: perScene,
      ),
      if (sceneCount >= 4)
        ScriptScene(
          number: 3,
          description:
              'Prova social ou demonstração prática relacionada a "$topic".',
          framing: 'Plano aberto para contexto + inserts em close',
          audio: 'Depoimento ou narração em tom $tone',
          lighting: 'Luz ambiente natural, evitar sombras duras',
          durationSeconds: perScene,
        ),
      if (sceneCount >= 5)
        ScriptScene(
          number: 4,
          description: 'Reforço do diferencial competitivo sobre "$topic".',
          framing: 'Plano médio',
          audio: 'Voz em tom $tone',
          lighting: 'Luz frontal suave',
          durationSeconds: perScene,
        ),
      ScriptScene(
        number: sceneCount,
        description:
            'Fechamento com chamada para ação clara sobre "$topic" — direcione '
            'para comentar, salvar ou clicar no link da bio.',
        framing: 'Close-up',
        audio: 'Voz em tom $tone, mais enfática',
        lighting: 'Luz frontal suave',
        durationSeconds: perScene,
      ),
    ];

    return GeneratedScript(
      hook: 'Gancho: "Você sabia que $topic pode mudar completamente o seu resultado?"',
      objective: 'Gerar reconhecimento e engajamento em torno de "$topic".',
      scenes: scenes,
      caption:
          '$topic 🎬 Descubra como aplicar isso ainda hoje. '
          'Salve esse post para não esquecer! #${topic.replaceAll(' ', '')} #conteudo #marketing',
      cta: 'Gostou? Comenta aqui embaixo e compartilha com quem precisa ver isso!',
    );
  }
}
