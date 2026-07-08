import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/chat_message.dart';

const _uuid = Uuid();

/// Gerencia o histórico da conversa com a assistente de IA.
///
/// Hoje responde com um eco simples para validar a experiência de chat;
/// quando o backend de IA for integrado, [sendMessage] passa a chamar o
/// serviço real em vez de [_mockReply].
class ChatNotifier extends Notifier<List<ChatMessage>> {
  @override
  List<ChatMessage> build() => [
        ChatMessage(
          id: _uuid.v4(),
          text:
              'Olá! Sou a assistente do VisionFlow. Posso te ajudar com '
              'roteiros, legendas, orçamentos, estratégia e muito mais. '
              'Como posso ajudar hoje?',
          sender: ChatSender.assistant,
          sentAt: DateTime.now(),
        ),
      ];

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    state = [
      ...state,
      ChatMessage(
        id: _uuid.v4(),
        text: text,
        sender: ChatSender.user,
        sentAt: DateTime.now(),
      ),
    ];

    state = [
      ...state,
      ChatMessage(
        id: _uuid.v4(),
        text: _mockReply(text),
        sender: ChatSender.assistant,
        sentAt: DateTime.now(),
      ),
    ];
  }

  String _mockReply(String prompt) {
    return 'Anotado: "$prompt". A integração com o motor de IA ainda está '
        'em construção — em breve eu vou responder de verdade com '
        'estratégias, roteiros e ideias personalizadas para o seu negócio.';
  }
}

final chatProvider =
    NotifierProvider<ChatNotifier, List<ChatMessage>>(ChatNotifier.new);
