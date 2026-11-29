import 'PerguntasEspecificasModel.dart';

class RC13Model implements PerguntasEspecificasModel {
  String? houveTrauma;
  String? quandoComecouADor;
  String? fezesOuVomitoComSangue;

  String? estaGestante;
  String? tempoDeGravidez;

  RC13Model({
    this.houveTrauma,
    this.quandoComecouADor,
    this.fezesOuVomitoComSangue,
    this.estaGestante,
    this.tempoDeGravidez,
  });

  factory RC13Model.fromMap(Map<String, dynamic> map) {
    return RC13Model(
      houveTrauma: map['houveTrauma']?.toString(),
      quandoComecouADor: map['quandoComecouADor']?.toString(),
      fezesOuVomitoComSangue: map['fezesOuVomitoComSangue']?.toString(),
      estaGestante: map['estaGestante']?.toString(),
      tempoDeGravidez: map['tempoDeGravidez']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'houveTrauma': houveTrauma,
      'quandoComecouADor': quandoComecouADor,
      'fezesOuVomitoComSangue': fezesOuVomitoComSangue,
      'estaGestante': estaGestante,
      'tempoDeGravidez': tempoDeGravidez,
    }..removeWhere((key, value) => value == null);
  }
}