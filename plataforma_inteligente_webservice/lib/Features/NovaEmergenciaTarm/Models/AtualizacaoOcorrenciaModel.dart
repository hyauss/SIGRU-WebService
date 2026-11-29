
class CampoAtualizadoModel {
  final String campo;
  final String valor;

  CampoAtualizadoModel({
    required this.campo,
    required this.valor,
  });

  factory CampoAtualizadoModel.fromJson(Map<String, dynamic> json) {
    return CampoAtualizadoModel(
      campo: (json['campo'] ?? '').toString(),
      valor: (json['valor'] ?? '').toString(),
    );
  }
}

class AtualizacaoOcorrenciaModel {
  final String origem;
  final DateTime? dataHora;
  final List<CampoAtualizadoModel> campos;

  AtualizacaoOcorrenciaModel({
    required this.origem,
    this.dataHora,
    required this.campos,
  });

  factory AtualizacaoOcorrenciaModel.fromJson(Map<String, dynamic> json) {
    final rawCampos = json['campos'];

    return AtualizacaoOcorrenciaModel(
      origem: (json['origem'] ?? '').toString(),
      dataHora: DateTime.tryParse(
        (json['dataHora'] ?? '').toString(),
      ),
      campos: rawCampos is List
          ? rawCampos
              .whereType<Map>()
              .map(
                (campo) => CampoAtualizadoModel.fromJson(
                  Map<String, dynamic>.from(campo),
                ),
              )
              .toList()
          : [],
    );
  }
}

class AtualizacaoCampoMr {
  final String origem;
  final DateTime? dataHora;
  final String valor;

  AtualizacaoCampoMr({
    required this.origem,
    this.dataHora,
    required this.valor,
  });
}
