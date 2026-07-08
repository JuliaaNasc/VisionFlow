/// Quem enviou uma mensagem no chat da assistente de IA.
enum ChatSender { user, assistant }

/// Uma mensagem trocada com a assistente de IA do VisionFlow.
class ChatMessage {
  final String id;
  final String text;
  final ChatSender sender;
  final DateTime sentAt;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.sender,
    required this.sentAt,
  });
}
