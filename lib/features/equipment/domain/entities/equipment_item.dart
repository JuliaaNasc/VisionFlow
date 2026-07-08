/// Categorias de equipamento cadastráveis no módulo.
enum EquipmentCategory {
  camera,
  lens,
  microphone,
  drone,
  tripod,
  light,
  battery,
  sdCard,
  charger,
  laptop,
  storage,
  bag,
  other,
}

/// Rótulo em português exibido na UI para cada categoria.
extension EquipmentCategoryLabel on EquipmentCategory {
  String get label => switch (this) {
        EquipmentCategory.camera => 'Câmera',
        EquipmentCategory.lens => 'Lente',
        EquipmentCategory.microphone => 'Microfone',
        EquipmentCategory.drone => 'Drone',
        EquipmentCategory.tripod => 'Tripé',
        EquipmentCategory.light => 'Iluminação',
        EquipmentCategory.battery => 'Bateria',
        EquipmentCategory.sdCard => 'Cartão SD',
        EquipmentCategory.charger => 'Carregador',
        EquipmentCategory.laptop => 'Notebook',
        EquipmentCategory.storage => 'HD/SSD',
        EquipmentCategory.bag => 'Mochila',
        EquipmentCategory.other => 'Outro',
      };
}

/// Um item do inventário de equipamentos da profissional, com dados de
/// manutenção e garantia para nunca perder o controle do patrimônio.
class EquipmentItem {
  final String id;
  final String name;
  final EquipmentCategory category;
  final double? value;
  final String? serialNumber;
  final DateTime? lastMaintenance;
  final DateTime? warrantyExpiration;
  final String condition;

  const EquipmentItem({
    required this.id,
    required this.name,
    required this.category,
    this.value,
    this.serialNumber,
    this.lastMaintenance,
    this.warrantyExpiration,
    this.condition = 'Bom',
  });

  factory EquipmentItem.fromJson(Map<String, dynamic> json) => EquipmentItem(
        id: json['id'] as String,
        name: json['name'] as String,
        category: EquipmentCategory.values
            .firstWhere((e) => e.name == json['category']),
        value: (json['value'] as num?)?.toDouble(),
        serialNumber: json['serialNumber'] as String?,
        lastMaintenance: json['lastMaintenance'] != null
            ? DateTime.parse(json['lastMaintenance'] as String)
            : null,
        warrantyExpiration: json['warrantyExpiration'] != null
            ? DateTime.parse(json['warrantyExpiration'] as String)
            : null,
        condition: json['condition'] as String? ?? 'Bom',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category.name,
        'value': value,
        'serialNumber': serialNumber,
        'lastMaintenance': lastMaintenance?.toIso8601String(),
        'warrantyExpiration': warrantyExpiration?.toIso8601String(),
        'condition': condition,
      };
}
