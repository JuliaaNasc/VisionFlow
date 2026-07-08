/// Um item do checklist de saída (ex.: "Levou bateria?"), marcado antes de
/// a profissional sair para uma gravação.
class ChecklistEntry {
  final String id;
  final String label;
  final bool checked;

  const ChecklistEntry({
    required this.id,
    required this.label,
    this.checked = false,
  });

  ChecklistEntry copyWith({bool? checked}) => ChecklistEntry(
        id: id,
        label: label,
        checked: checked ?? this.checked,
      );
}
