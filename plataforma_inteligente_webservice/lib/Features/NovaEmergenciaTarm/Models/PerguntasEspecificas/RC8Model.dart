import 'PerguntasEspecificasModel.dart';

class RC8Model implements PerguntasEspecificasModel {
  String? comoOcorreu;
  String? perdeuOsSentidos;
  String? barulhoAoRespirar;
  String? orientadoOuConfuso;

  RC8Model({
    this.comoOcorreu,
    this.perdeuOsSentidos,
    this.barulhoAoRespirar,
    this.orientadoOuConfuso,
  });

  factory RC8Model.fromMap(Map<String, dynamic> map) {
    return RC8Model(
      comoOcorreu: map['comoOcorreu']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      barulhoAoRespirar: map['barulhoAoRespirar']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'comoOcorreu': comoOcorreu,
      'perdeuOsSentidos': perdeuOsSentidos,
      'barulhoAoRespirar': barulhoAoRespirar,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}