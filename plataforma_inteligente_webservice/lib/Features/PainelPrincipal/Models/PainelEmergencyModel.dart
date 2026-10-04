class PainelEmergencyModel {
  final String number;
  final String severity;
  final String nickname;
  final String city;
  final String neighborhood;
  final String resource;
  final String status;
  final bool hasBrevityRequest;

  const PainelEmergencyModel({
    required this.number,
    required this.severity,
    required this.nickname,
    required this.city,
    required this.neighborhood,
    required this.resource,
    this.status = 'Aguardando empenho',
    this.hasBrevityRequest = false,
  });

  PainelEmergencyModel copyWith({
    String? resource,
    String? status,
    bool? hasBrevityRequest,
  }) {
    return PainelEmergencyModel(
      number: number,
      severity: severity,
      nickname: nickname,
      city: city,
      neighborhood: neighborhood,
      resource: resource ?? this.resource,
      status: status ?? this.status,
      hasBrevityRequest: hasBrevityRequest ?? this.hasBrevityRequest,
    );
  }
}
