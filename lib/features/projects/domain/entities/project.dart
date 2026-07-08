/// Status geral de um projeto, do briefing à entrega.
enum ProjectPhase { briefing, planning, production, editing, review, delivered }

/// Uma etapa do checklist de um projeto (gerado automaticamente conforme o
/// tipo de projeto — ensaio, casamento, evento, reels, etc.).
class ChecklistStep {
  final String id;
  final String description;
  final bool done;

  const ChecklistStep({
    required this.id,
    required this.description,
    this.done = false,
  });

  ChecklistStep copyWith({bool? done}) => ChecklistStep(
        id: id,
        description: description,
        done: done ?? this.done,
      );

  factory ChecklistStep.fromJson(Map<String, dynamic> json) => ChecklistStep(
        id: json['id'] as String,
        description: json['description'] as String,
        done: json['done'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'done': done,
      };
}

/// Ficha completa de um projeto: do objetivo à entrega e feedback do
/// cliente, passando por roteiro, referências, orçamento e equipe.
class Project {
  final String id;
  final String name;
  final String clientId;
  final String? objective;
  final ProjectPhase phase;
  final DateTime deadline;
  final List<ChecklistStep> checklist;
  final List<String> teamMemberIds;
  final List<String> fileUrls;
  final String? script;
  final List<String> referenceUrls;
  final String? storyboardNotes;
  final String? moodboardNotes;
  final String? observations;
  final double? budget;
  final bool paid;
  final String? deliveryUrl;
  final String? clientFeedback;

  const Project({
    required this.id,
    required this.name,
    required this.clientId,
    required this.deadline,
    this.objective,
    this.phase = ProjectPhase.briefing,
    this.checklist = const [],
    this.teamMemberIds = const [],
    this.fileUrls = const [],
    this.script,
    this.referenceUrls = const [],
    this.storyboardNotes,
    this.moodboardNotes,
    this.observations,
    this.budget,
    this.paid = false,
    this.deliveryUrl,
    this.clientFeedback,
  });

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        id: json['id'] as String,
        name: json['name'] as String,
        clientId: json['clientId'] as String,
        objective: json['objective'] as String?,
        phase: ProjectPhase.values.firstWhere((e) => e.name == json['phase']),
        deadline: DateTime.parse(json['deadline'] as String),
        checklist: (json['checklist'] as List? ?? [])
            .map((e) => ChecklistStep.fromJson(e as Map<String, dynamic>))
            .toList(),
        teamMemberIds:
            (json['teamMemberIds'] as List?)?.cast<String>() ?? const [],
        fileUrls: (json['fileUrls'] as List?)?.cast<String>() ?? const [],
        script: json['script'] as String?,
        referenceUrls:
            (json['referenceUrls'] as List?)?.cast<String>() ?? const [],
        storyboardNotes: json['storyboardNotes'] as String?,
        moodboardNotes: json['moodboardNotes'] as String?,
        observations: json['observations'] as String?,
        budget: (json['budget'] as num?)?.toDouble(),
        paid: json['paid'] as bool? ?? false,
        deliveryUrl: json['deliveryUrl'] as String?,
        clientFeedback: json['clientFeedback'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'clientId': clientId,
        'objective': objective,
        'phase': phase.name,
        'deadline': deadline.toIso8601String(),
        'checklist': checklist.map((e) => e.toJson()).toList(),
        'teamMemberIds': teamMemberIds,
        'fileUrls': fileUrls,
        'script': script,
        'referenceUrls': referenceUrls,
        'storyboardNotes': storyboardNotes,
        'moodboardNotes': moodboardNotes,
        'observations': observations,
        'budget': budget,
        'paid': paid,
        'deliveryUrl': deliveryUrl,
        'clientFeedback': clientFeedback,
      };
}
