/// Identidade visual de marca do cliente (usada pela IA para manter
/// consistência de conteúdo gerado).
class BrandIdentity {
  final List<String> colors;
  final String? logoUrl;
  final String? toneOfVoice;

  const BrandIdentity({this.colors = const [], this.logoUrl, this.toneOfVoice});

  factory BrandIdentity.fromJson(Map<String, dynamic> json) => BrandIdentity(
        colors: (json['colors'] as List?)?.cast<String>() ?? const [],
        logoUrl: json['logoUrl'] as String?,
        toneOfVoice: json['toneOfVoice'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'colors': colors,
        'logoUrl': logoUrl,
        'toneOfVoice': toneOfVoice,
      };
}

/// Ficha completa de um cliente no CRM do VisionFlow.
///
/// Cobre todo o ciclo de relacionamento: dados de contato, redes sociais,
/// briefing estratégico, arquivos, histórico e financeiro — permitindo que
/// a profissional nunca perca contexto sobre um cliente.
class Client {
  final String id;
  final String name;
  final String? company;
  final String? phone;
  final String? whatsapp;
  final String? instagram;
  final String? facebook;
  final String? linkedin;
  final String? address;
  final DateTime? birthday;
  final DateTime firstContactDate;

  // Briefing inteligente
  final String? objectives;
  final String? competitors;
  final String? targetAudience;
  final String? differentiators;
  final String? desiredEmotion;
  final String? servicesOffered;
  final String? problemSolved;
  final String? personality;
  final BrandIdentity brandIdentity;

  /// Estratégia sugerida a partir das respostas do briefing. Hoje é gerada
  /// por um template local (ver `BriefingGenerator`); quando a IA real for
  /// integrada, este campo passa a vir do backend.
  final String? generatedStrategy;

  // Relacionamento
  final List<String> fileUrls;
  final List<String> photoUrls;
  final List<String> videoUrls;
  final String? contractUrl;
  final String? briefingNotes;
  final String? observations;
  final List<String> checklist;

  const Client({
    required this.id,
    required this.name,
    required this.firstContactDate,
    this.company,
    this.phone,
    this.whatsapp,
    this.instagram,
    this.facebook,
    this.linkedin,
    this.address,
    this.birthday,
    this.objectives,
    this.competitors,
    this.targetAudience,
    this.differentiators,
    this.desiredEmotion,
    this.servicesOffered,
    this.problemSolved,
    this.personality,
    this.brandIdentity = const BrandIdentity(),
    this.generatedStrategy,
    this.fileUrls = const [],
    this.photoUrls = const [],
    this.videoUrls = const [],
    this.contractUrl,
    this.briefingNotes,
    this.observations,
    this.checklist = const [],
  });

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        id: json['id'] as String,
        name: json['name'] as String,
        company: json['company'] as String?,
        phone: json['phone'] as String?,
        whatsapp: json['whatsapp'] as String?,
        instagram: json['instagram'] as String?,
        facebook: json['facebook'] as String?,
        linkedin: json['linkedin'] as String?,
        address: json['address'] as String?,
        birthday: json['birthday'] != null
            ? DateTime.parse(json['birthday'] as String)
            : null,
        firstContactDate: DateTime.parse(json['firstContactDate'] as String),
        objectives: json['objectives'] as String?,
        competitors: json['competitors'] as String?,
        targetAudience: json['targetAudience'] as String?,
        differentiators: json['differentiators'] as String?,
        desiredEmotion: json['desiredEmotion'] as String?,
        servicesOffered: json['servicesOffered'] as String?,
        problemSolved: json['problemSolved'] as String?,
        personality: json['personality'] as String?,
        brandIdentity: json['brandIdentity'] != null
            ? BrandIdentity.fromJson(
                json['brandIdentity'] as Map<String, dynamic>)
            : const BrandIdentity(),
        generatedStrategy: json['generatedStrategy'] as String?,
        fileUrls: (json['fileUrls'] as List?)?.cast<String>() ?? const [],
        photoUrls: (json['photoUrls'] as List?)?.cast<String>() ?? const [],
        videoUrls: (json['videoUrls'] as List?)?.cast<String>() ?? const [],
        contractUrl: json['contractUrl'] as String?,
        briefingNotes: json['briefingNotes'] as String?,
        observations: json['observations'] as String?,
        checklist: (json['checklist'] as List?)?.cast<String>() ?? const [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'company': company,
        'phone': phone,
        'whatsapp': whatsapp,
        'instagram': instagram,
        'facebook': facebook,
        'linkedin': linkedin,
        'address': address,
        'birthday': birthday?.toIso8601String(),
        'firstContactDate': firstContactDate.toIso8601String(),
        'objectives': objectives,
        'competitors': competitors,
        'targetAudience': targetAudience,
        'differentiators': differentiators,
        'desiredEmotion': desiredEmotion,
        'servicesOffered': servicesOffered,
        'problemSolved': problemSolved,
        'personality': personality,
        'brandIdentity': brandIdentity.toJson(),
        'generatedStrategy': generatedStrategy,
        'fileUrls': fileUrls,
        'photoUrls': photoUrls,
        'videoUrls': videoUrls,
        'contractUrl': contractUrl,
        'briefingNotes': briefingNotes,
        'observations': observations,
        'checklist': checklist,
      };
}
