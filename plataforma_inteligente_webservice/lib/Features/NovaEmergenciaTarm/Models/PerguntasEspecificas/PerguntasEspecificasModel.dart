class PerguntaEspecificaModel {
  final String title;
  final String value;

  const PerguntaEspecificaModel({
    required this.title,
    required this.value,
  });

  String get titulo => title;
  String get valor => value;

  factory PerguntaEspecificaModel.fromMap(Map<String, dynamic> map) {
    return PerguntaEspecificaModel(
      title: (map['title'] ?? map['titulo'] ?? '').toString(),
      value: (map['value'] ?? map['valor'] ?? '').toString(),
    );
  }

  factory PerguntaEspecificaModel.fromJson(Map<String, dynamic> json) =>
      PerguntaEspecificaModel.fromMap(json);

  Map<String, dynamic> toJson() => {
    'title': title,
    'value': value,
  };
}

typedef PerguntasEspecificasModel = PerguntaEspecificaModel;