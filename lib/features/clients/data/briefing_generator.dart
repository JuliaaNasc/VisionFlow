import '../domain/entities/client.dart';

/// Gera uma sugestão de estratégia a partir das respostas do briefing
/// inteligente.
///
/// Hoje usa um template determinístico local; é o ponto de extensão exato
/// onde entrará a chamada a um motor de IA real no futuro — a assinatura do
/// método já é a que um serviço de IA usaria (recebe as respostas, devolve
/// texto pronto).
class BriefingGenerator {
  static String generate({
    required String? objectives,
    required String? targetAudience,
    required String? competitors,
    required String? differentiators,
    required String? desiredEmotion,
    required String? servicesOffered,
    required String? problemSolved,
    required String? personality,
  }) {
    final buffer = StringBuffer();

    buffer.writeln('Posicionamento sugerido:');
    buffer.writeln(
      'Uma marca com personalidade "${personality ?? 'a definir'}" que resolve '
      '"${problemSolved ?? 'a dor do cliente'}" para ${targetAudience ?? 'seu público-alvo'}, '
      'transmitindo a sensação de ${desiredEmotion ?? 'confiança'}.',
    );
    buffer.writeln();
    buffer.writeln('Diferenciais a explorar no conteúdo:');
    buffer.writeln(differentiators ?? '— defina o que torna essa marca única em relação a ${competrsOrFallback(competitors)}.');
    buffer.writeln();
    buffer.writeln('Linha editorial sugerida:');
    buffer.writeln(
      '3 pilares de conteúdo: bastidores/autoridade, prova social e '
      'demonstração de ${servicesOffered ?? 'produtos/serviços'}, sempre '
      'reforçando o objetivo de ${objectives ?? 'gerar reconhecimento de marca'}.',
    );

    return buffer.toString().trim();
  }

  static String competrsOrFallback(String? competitors) =>
      (competitors == null || competitors.trim().isEmpty)
          ? 'seus concorrentes'
          : competitors;

  /// Retorna uma cópia do [client] com [Client.generatedStrategy] preenchido
  /// a partir das respostas do briefing já salvas na ficha.
  static Client applyStrategy(Client client) {
    final strategy = generate(
      objectives: client.objectives,
      targetAudience: client.targetAudience,
      competitors: client.competitors,
      differentiators: client.differentiators,
      desiredEmotion: client.desiredEmotion,
      servicesOffered: client.servicesOffered,
      problemSolved: client.problemSolved,
      personality: client.personality,
    );
    return Client(
      id: client.id,
      name: client.name,
      firstContactDate: client.firstContactDate,
      company: client.company,
      phone: client.phone,
      whatsapp: client.whatsapp,
      instagram: client.instagram,
      facebook: client.facebook,
      linkedin: client.linkedin,
      address: client.address,
      birthday: client.birthday,
      objectives: client.objectives,
      competitors: client.competitors,
      targetAudience: client.targetAudience,
      differentiators: client.differentiators,
      desiredEmotion: client.desiredEmotion,
      servicesOffered: client.servicesOffered,
      problemSolved: client.problemSolved,
      personality: client.personality,
      brandIdentity: client.brandIdentity,
      generatedStrategy: strategy,
    );
  }
}
