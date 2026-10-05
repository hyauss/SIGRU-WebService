class PainelResourceModel {
  final String name;
  final String status;
  final String location;
  final String type;
  final String health;
  final String approximateDistance;

  const PainelResourceModel({
    required this.name,
    required this.status,
    required this.location,
    this.type = '—',
    this.health = '—',
    this.approximateDistance = '—',
  });

  PainelResourceModel copyWith({
    String? status,
    String? type,
    String? health,
    String? approximateDistance,
  }) {
    return PainelResourceModel(
      name: name,
      status: status ?? this.status,
      location: location,
      type: type ?? this.type,
      health: health ?? this.health,
      approximateDistance: approximateDistance ?? this.approximateDistance,
    );
  }
}
