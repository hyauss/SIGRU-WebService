class PainelResourceModel {
  final String nome;
  final String status;
  final String localizacao;
  final String tipo;
  final String estadoSaude;
  final String distanciaAproximada;
  final String falhas;
  final String testes;
  final String emissao;
  final String airbag;
  final String estabilidade;
  final String bateria;
  final String temperaturaArrefecimento;
  final String temperaturaOleo;
  final String combustivel;
  final String pressaoCombustivel;
  final String rpm;
  final String velocidade;
  final String fluxoArEntrada;
  final String acelerador;
  final String pressaoColetor;
  final String vin;
  final String placa;
  final String latitude;
  final String longitude;

  const PainelResourceModel({
    required this.nome,
    required this.status,
    required this.localizacao,
    this.tipo = '—',
    this.estadoSaude = '—',
    this.distanciaAproximada = '—',
    this.falhas = 'Não informado',
    this.testes = 'Não informado',
    this.emissao = 'Não informado',
    this.airbag = 'Não informado',
    this.estabilidade = 'Não informado',
    this.bateria = 'Não informado',
    this.temperaturaArrefecimento = 'Não informado',
    this.temperaturaOleo = 'Não informado',
    this.combustivel = 'Não informado',
    this.pressaoCombustivel = 'Não informado',
    this.rpm = 'Não informado',
    this.velocidade = 'Não informado',
    this.fluxoArEntrada = 'Não informado',
    this.acelerador = 'Não informado',
    this.pressaoColetor = 'Não informado',
    this.vin = 'Não informado',
    this.placa = 'Não informado',
    this.latitude = 'Não informado',
    this.longitude = 'Não informado',
  });

  PainelResourceModel copyWith({
    String? status,
    String? tipo,
    String? estadoSaude,
    String? distanciaAproximada,
  }) {
    return PainelResourceModel(
      nome: nome,
      status: status ?? this.status,
      localizacao: localizacao,
      tipo: tipo ?? this.tipo,
      estadoSaude: estadoSaude ?? this.estadoSaude,
      distanciaAproximada:
          distanciaAproximada ?? this.distanciaAproximada,
      falhas: falhas,
      testes: testes,
      emissao: emissao,
      airbag: airbag,
      estabilidade: estabilidade,
      bateria: bateria,
      temperaturaArrefecimento: temperaturaArrefecimento,
      temperaturaOleo: temperaturaOleo,
      combustivel: combustivel,
      pressaoCombustivel: pressaoCombustivel,
      rpm: rpm,
      velocidade: velocidade,
      fluxoArEntrada: fluxoArEntrada,
      acelerador: acelerador,
      pressaoColetor: pressaoColetor,
      vin: vin,
      placa: placa,
      latitude: latitude,
      longitude: longitude,
    );
  }
}
