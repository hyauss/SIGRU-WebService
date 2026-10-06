import 'PerguntasEspecificasModel.dart';

class RC6Model implements PerguntasEspecificasModel {
  String? quantoTempoFaz;
  String? jaTeveADorAntes;
  String? teveAlgumDesmaio;
  String? orientadoOuConfuso;
  String? sentindoMaisAlgumaCoisa;
  String? fazAlgumTratamento;
  String? houveTrauma;

  RC6Model({
    this.quantoTempoFaz,
    this.jaTeveADorAntes,
    this.teveAlgumDesmaio,
    this.orientadoOuConfuso,
    this.sentindoMaisAlgumaCoisa,
    this.fazAlgumTratamento,
    this.houveTrauma,
  });

  factory RC6Model.fromMap(Map<String, dynamic> map) {
    return RC6Model(
      quantoTempoFaz: map['quantoTempoFaz']?.toString(),
      jaTeveADorAntes: map['jaTeveADorAntes']?.toString(),
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      sentindoMaisAlgumaCoisa: map['sentindoMaisAlgumaCoisa']?.toString(),
      fazAlgumTratamento: map['fazAlgumTratamento']?.toString(),
      houveTrauma: map['houveTrauma']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quantoTempoFaz': quantoTempoFaz,
      'jaTeveADorAntes': jaTeveADorAntes,
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'orientadoOuConfuso': orientadoOuConfuso,
      'sentindoMaisAlgumaCoisa': sentindoMaisAlgumaCoisa,
      'fazAlgumTratamento': fazAlgumTratamento,
      'houveTrauma': houveTrauma,
    }..removeWhere((key, value) => value == null);
  }
}