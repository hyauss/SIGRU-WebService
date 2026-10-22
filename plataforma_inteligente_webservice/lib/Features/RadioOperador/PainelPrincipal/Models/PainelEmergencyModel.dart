class PainelEmergencyModel {
  final String? id;
  final String numero;
  final String gravidade;
  final String apelido;
  final String municipio;
  final String bairro;
  final String recurso;
  final String recursoSolicitado;
  final String logradouro;
  final String numeroEndereco;
  final String pontoReferenciaLocal;
  final String avenidaProximaConhecida;
  final String pontoReferenciaAvenida;
  final String status;
  final String hospitalUpa;
  final bool hasCobrancaAlerta;
  String get nivelGravidade => switch (gravidade.trim().toUpperCase()) {
    'VERMELHO' => 'Vermelho',
    'AMARELO' => 'Amarelo',
    'VERDE' => 'Verde',
    'AZUL' => 'Azul',
    _ => 'Não informado',
  };

  String get idParaDetalhes {
    final identificador = id?.trim();
    return identificador == null || identificador.isEmpty
        ? numero
        : identificador;
  }

  const PainelEmergencyModel({
    this.id,
    required this.numero,
    required this.gravidade,
    required this.apelido,
    required this.municipio,
    required this.bairro,
    required this.recurso,
    this.recursoSolicitado = 'Não informado',
    this.logradouro = 'Não informado',
    this.numeroEndereco = 'Não informado',
    this.pontoReferenciaLocal = 'Não informado',
    this.avenidaProximaConhecida = 'Não informado',
    this.pontoReferenciaAvenida = 'Não informado',
    this.status = 'Aguardando empenho',
    this.hospitalUpa = 'Não informado',
    this.hasCobrancaAlerta = false,
  });

  PainelEmergencyModel copyWith({
    String? recurso,
    String? recursoSolicitado,
    String? logradouro,
    String? numeroEndereco,
    String? pontoReferenciaLocal,
    String? avenidaProximaConhecida,
    String? pontoReferenciaAvenida,
    String? status,
    String? hospitalUpa,
    bool? hasCobrancaAlerta,
  }) {
    return PainelEmergencyModel(
      id: id,
      numero: numero,
      gravidade: gravidade,
      apelido: apelido,
      municipio: municipio,
      bairro: bairro,
      recurso: recurso ?? this.recurso,
      recursoSolicitado: recursoSolicitado ?? this.recursoSolicitado,
      logradouro: logradouro ?? this.logradouro,
      numeroEndereco: numeroEndereco ?? this.numeroEndereco,
      pontoReferenciaLocal:
          pontoReferenciaLocal ?? this.pontoReferenciaLocal,
      avenidaProximaConhecida:
          avenidaProximaConhecida ?? this.avenidaProximaConhecida,
      pontoReferenciaAvenida:
          pontoReferenciaAvenida ?? this.pontoReferenciaAvenida,
      status: status ?? this.status,
      hospitalUpa: hospitalUpa ?? this.hospitalUpa,
      hasCobrancaAlerta:
          hasCobrancaAlerta ?? this.hasCobrancaAlerta,
    );
  }
}
