class PainelEmergencyModel {
  final String? occurrenceId;
  final String number;
  final String severity;
  final String nickname;
  final String city;
  final String neighborhood;
  final String resource;
  final String status;
  final bool hasBrevityRequest;

  String get detailsId {
    final id = occurrenceId?.trim();
    return id == null || id.isEmpty ? number : id;
  }

  const PainelEmergencyModel({
    this.occurrenceId,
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
      occurrenceId: occurrenceId,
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
