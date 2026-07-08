/// Status possíveis de um projeto, usados nos resumos exibidos no Dashboard.
enum ProjectStatus { onTrack, atRisk, overdue, delivered }

/// Versão resumida de um projeto para exibição em listas do Dashboard
/// (a entidade completa vive no módulo de Projetos).
class ProjectSummary {
  final String id;
  final String name;
  final String clientName;
  final DateTime deadline;
  final double progress;
  final ProjectStatus status;

  const ProjectSummary({
    required this.id,
    required this.name,
    required this.clientName,
    required this.deadline,
    required this.progress,
    required this.status,
  });

  factory ProjectSummary.fromJson(Map<String, dynamic> json) => ProjectSummary(
        id: json['id'] as String,
        name: json['name'] as String,
        clientName: json['clientName'] as String,
        deadline: DateTime.parse(json['deadline'] as String),
        progress: (json['progress'] as num).toDouble(),
        status:
            ProjectStatus.values.firstWhere((e) => e.name == json['status']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'clientName': clientName,
        'deadline': deadline.toIso8601String(),
        'progress': progress,
        'status': status.name,
      };
}
