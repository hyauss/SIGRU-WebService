
enum TipoAcaoMR {
  regular,        // Botão Preto: Regular >
  riscoRelatado,  // Botão Vermelho: Risco relatado >
  definirConduta, // Botão Azul: Definir conduta >
  finalizar,      // Botão Verde: Finalizar ✓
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

  MedicoReguladorEmergenciaModel({
    this.id,
    required this.numero,
    required this.apelido,
    required this.tipoLigacao,
    required this.status,
    this.hasCobrancaAlerta = false,
    required this.acaoTipo,
  });
}