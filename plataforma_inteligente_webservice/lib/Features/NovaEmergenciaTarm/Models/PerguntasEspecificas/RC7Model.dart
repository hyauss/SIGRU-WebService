import 'PerguntasEspecificasModel.dart';

class RC7Model implements PerguntasEspecificasModel {
  String? quantoTempoFaz;
  String? orientadoOuConfuso;
  String? epileptico;
  String? estaTomandoOsRemedios;
  String? teveQuantasVezes;
  String? consegueMovimentarPescoco;
  String? bateuACabeca;
  String? bateuAntesOuDepoisDaConvulsao;
  String? usouAlcool;
  String? usouDrogas;

  RC7Model({
    this.quantoTempoFaz,
    this.orientadoOuConfuso,
    this.epileptico,
    this.estaTomandoOsRemedios,
    this.teveQuantasVezes,
    this.consegueMovimentarPescoco,
    this.bateuACabeca,
    this.bateuAntesOuDepoisDaConvulsao,
    this.usouAlcool,
    this.usouDrogas,
  });

  factory RC7Model.fromMap(Map<String, dynamic> map) {
    return RC7Model(
      quantoTempoFaz: map['quantoTempoFaz']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      epileptico: map['epileptico']?.toString(),
      estaTomandoOsRemedios: map['estaTomandoOsRemedios']?.toString(),
      teveQuantasVezes: map['teveQuantasVezes']?.toString(),
      consegueMovimentarPescoco:
          map['consegueMovimentarPescoco']?.toString(),
      bateuACabeca: map['bateuACabeca']?.toString(),
      bateuAntesOuDepoisDaConvulsao:
          map['bateuAntesOuDepoisDaConvulsao']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      usouDrogas: map['usouDrogas']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quantoTempoFaz': quantoTempoFaz,
      'orientadoOuConfuso': orientadoOuConfuso,
      'epileptico': epileptico,
      'estaTomandoOsRemedios': estaTomandoOsRemedios,
      'teveQuantasVezes': teveQuantasVezes,
      'consegueMovimentarPescoco': consegueMovimentarPescoco,
      'bateuACabeca': bateuACabeca,
      'bateuAntesOuDepoisDaConvulsao': bateuAntesOuDepoisDaConvulsao,
      'usouAlcool': usouAlcool,
      'usouDrogas': usouDrogas,
    }..removeWhere((key, value) => value == null);
  }
}