import 'PerguntasEspecificasModel.dart';

class RC19Model implements PerguntasEspecificasModel {
  String? temCostumeDeBeber;
  String? usouAlcool;
  String? usouDrogas;
  String? quantoTempoSemAlcool;
  String? perdeuOsSentidos;
  String? orientadoOuConfuso;
  String? bateuACabeca;
  String? temDoencaMental;
  String? qualDoenca;

  RC19Model({
    this.temCostumeDeBeber,
    this.usouAlcool,
    this.usouDrogas,
    this.quantoTempoSemAlcool,
    this.perdeuOsSentidos,
    this.orientadoOuConfuso,
    this.bateuACabeca,
    this.temDoencaMental,
    this.qualDoenca,
  });

  factory RC19Model.fromMap(Map<String, dynamic> map) {
    return RC19Model(
      temCostumeDeBeber: map['temCostumeDeBeber']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      usouDrogas: map['usouDrogas']?.toString(),
      quantoTempoSemAlcool: map['quantoTempoSemAlcool']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      bateuACabeca: map['bateuACabeca']?.toString(),
      temDoencaMental: map['temDoencaMental']?.toString(),
      qualDoenca: map['qualDoenca']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'temCostumeDeBeber': temCostumeDeBeber,
      'usouAlcool': usouAlcool,
      'usouDrogas': usouDrogas,
      'quantoTempoSemAlcool': quantoTempoSemAlcool,
      'perdeuOsSentidos': perdeuOsSentidos,
      'orientadoOuConfuso': orientadoOuConfuso,
      'bateuACabeca': bateuACabeca,
      'temDoencaMental': temDoencaMental,
      'qualDoenca': qualDoenca,
    }..removeWhere((key, value) => value == null);
  }
}