import 'PerguntasEspecificasModel.dart';

class RC10Model implements PerguntasEspecificasModel {
  String? teveAlgumDesmaio;
  String? orientadoOuConfuso;
  String? convulsionou;

  RC10Model({
    this.teveAlgumDesmaio,
    this.orientadoOuConfuso,
    this.convulsionou,
  });

  factory RC10Model.fromMap(Map<String, dynamic> map) {
    return RC10Model(
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'orientadoOuConfuso': orientadoOuConfuso,
      'convulsionou': convulsionou,
    }..removeWhere((key, value) => value == null);
  }
}