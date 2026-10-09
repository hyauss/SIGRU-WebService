class EmergenciaModel {
  final String id;

  final String telefoneSolicitante;
  final String apelido;
  final String logradouro;

  final String? falaDoPaciente;
  final String? consegueFalar;
  final String? mexeOsBracos;
  final String? mexeAsPernas;
  final String? estaSangrando;
  final String? quantoOndeSangrando;
  final String? respiracaoPaciente;
  final String? estaComFaltaDeAr;
  final String? corPeleNormal;
  final String? peleQuenteOuFria;
  final String? queixasAdicionais;

  final String status;

  EmergenciaModel({
    required this.id,
    required this.telefoneSolicitante,
    required this.apelido,
    required this.logradouro,
    this.falaDoPaciente,
    this.consegueFalar,
    this.mexeOsBracos,
    this.mexeAsPernas,
    this.estaSangrando,
    this.quantoOndeSangrando,
    this.respiracaoPaciente,
    this.estaComFaltaDeAr,
    this.corPeleNormal,
    this.peleQuenteOuFria,
    this.queixasAdicionais,
    required this.status,
  });

  factory EmergenciaModel.fromJson(Map<String, dynamic> json) {
    final solicitante = json['solicitante'] is Map ? json['solicitante'] as Map : null;
    final localizacao = json['localizacao'] is Map ? json['localizacao'] as Map : null;
    final triagem = json['triagemTarm'] is Map ? json['triagemTarm'] as Map : null;

    final telefone = (solicitante?['telefone'] ?? json['telefoneSolicitante'] ?? '').toString();
    final apelido = (triagem?['apelido'] ?? json['apelido'] ?? json['emergencyMotive'] ?? 'Não informado').toString();
    final logradouro = (localizacao?['logradouro'] ?? localizacao?['endereco'] ?? json['logradouro'] ?? json['address'] ?? '').toString();

    return EmergenciaModel(
      id: (json['id'] ?? '').toString(),
      telefoneSolicitante: telefone,
      apelido: apelido,
      logradouro: logradouro,
      falaDoPaciente: (triagem?['falaDoPaciente'] ?? json['falaDoPaciente'])?.toString(),
      consegueFalar: (triagem?['consegueFalar'] ?? json['consegueFalar'])?.toString(),
      mexeOsBracos: (triagem?['mexeOsBracos'] ?? json['mexeOsBracos'])?.toString(),
      mexeAsPernas: (triagem?['mexeAsPernas'] ?? json['mexeAsPernas'])?.toString(),
      estaSangrando: (triagem?['estaSangrando'] ?? json['estaSangrando'])?.toString(),
      quantoOndeSangrando: (triagem?['quantoOndeSangrando'] ?? json['quantoOndeSangrando'])?.toString(),
      respiracaoPaciente: (triagem?['respiracaoPaciente'] ?? json['respiracaoPaciente'])?.toString(),
      estaComFaltaDeAr: (triagem?['estaComFaltaDeAr'] ?? json['estaComFaltaDeAr'])?.toString(),
      corPeleNormal: (triagem?['corPeleNormal'] ?? json['corPeleNormal'])?.toString(),
      peleQuenteOuFria: (triagem?['peleQuenteOuFria'] ?? json['peleQuenteOuFria'])?.toString(),
      queixasAdicionais: (triagem?['queixasAdicionais'] ?? json['queixasAdicionais'])?.toString(),
      status: json['status'] ?? '',
    );
  }
}