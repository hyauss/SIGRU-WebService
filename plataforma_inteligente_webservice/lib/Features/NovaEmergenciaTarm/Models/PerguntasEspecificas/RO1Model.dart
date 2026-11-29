import 'PerguntasEspecificasModel.dart';

class RO1Model implements PerguntasEspecificasModel {
  String? sangramentoTemCoagulos;
  String? sangramentoUltrapassaRoupas;
  String? temDorAbdominal;
  String? comoEEssaDor;
  String? estaGestante;
  String? tempoDeGravidez;

  RO1Model({
    this.sangramentoTemCoagulos,
    this.sangramentoUltrapassaRoupas,
    this.temDorAbdominal,
    this.comoEEssaDor,
    this.estaGestante,
    this.tempoDeGravidez,
  });

  factory RO1Model.fromMap(Map<String, dynamic> map) {
    return RO1Model(
      sangramentoTemCoagulos: map['sangramentoTemCoagulos']?.toString(),
      sangramentoUltrapassaRoupas:
          map['sangramentoUltrapassaRoupas']?.toString(),
      temDorAbdominal: map['temDorAbdominal']?.toString(),
      comoEEssaDor: map['comoEEssaDor']?.toString(),
      estaGestante: map['estaGestante']?.toString(),
      tempoDeGravidez: map['tempoDeGravidez']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'sangramentoTemCoagulos': sangramentoTemCoagulos,
      'sangramentoUltrapassaRoupas': sangramentoUltrapassaRoupas,
      'temDorAbdominal': temDorAbdominal,
      'comoEEssaDor': comoEEssaDor,
      'estaGestante': estaGestante,
      'tempoDeGravidez': tempoDeGravidez,
    }..removeWhere((key, value) => value == null);
  }
}