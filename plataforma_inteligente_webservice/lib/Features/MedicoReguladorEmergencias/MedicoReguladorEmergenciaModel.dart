enum TipoAcaoMR {
  regular,
  riscoRelatado,
  definirConduta,
  finalizar,
  nenhuma,
}

class MedicoReguladorEmergenciaModel {
  final String? id;
  final String numero;
  final String apelido;
  final String tipoLigacao;
  final String status;
  final bool hasCobrancaAlerta;
  final TipoAcaoMR acaoTipo;
  final String? relatoRisco;

  MedicoReguladorEmergenciaModel({
    this.id,
    required this.numero,
    required this.apelido,
    required this.tipoLigacao,
    required this.status,
    this.hasCobrancaAlerta = false,
    required this.acaoTipo,
    this.relatoRisco,
  });
}