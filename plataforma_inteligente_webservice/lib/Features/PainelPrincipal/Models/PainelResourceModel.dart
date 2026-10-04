class PainelResourceModel {
  final String name;
  final String status;
  final String location;

  const PainelResourceModel({
    required this.name,
    required this.status,
    required this.location,
  });

  PainelResourceModel copyWith({String? status}) {
    return PainelResourceModel(
      name: name,
      status: status ?? this.status,
      location: location,
    );
  }
}
