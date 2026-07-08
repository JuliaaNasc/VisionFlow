/// Tipos de compromisso que podem aparecer na agenda do dia.
enum AgendaItemType { meeting, shooting, delivery, editing, call }

/// Um compromisso da agenda do dia exibido no Dashboard.
///
/// Modelo pensado para já nascer serializável, facilitando a futura
/// integração com um backend (Firebase/Supabase) sem retrabalho.
class AgendaItem {
  final String id;
  final String title;
  final String clientName;
  final DateTime start;
  final DateTime end;
  final AgendaItemType type;

  const AgendaItem({
    required this.id,
    required this.title,
    required this.clientName,
    required this.start,
    required this.end,
    required this.type,
  });

  factory AgendaItem.fromJson(Map<String, dynamic> json) => AgendaItem(
        id: json['id'] as String,
        title: json['title'] as String,
        clientName: json['clientName'] as String,
        start: DateTime.parse(json['start'] as String),
        end: DateTime.parse(json['end'] as String),
        type: AgendaItemType.values.firstWhere((e) => e.name == json['type']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'clientName': clientName,
        'start': start.toIso8601String(),
        'end': end.toIso8601String(),
        'type': type.name,
      };
}
