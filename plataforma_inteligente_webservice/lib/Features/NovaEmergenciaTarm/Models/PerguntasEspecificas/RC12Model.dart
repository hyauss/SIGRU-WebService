import 'PerguntasEspecificasModel.dart';

class RC12Model implements PerguntasEspecificasModel {
  String? quandoComecouFaltaDeAr;
  String? perdeuOsSentidos;
  String? teveAbaloEmocional;
  String? usouAlcool;

  String? orientadoOuConfuso;

  RC12Model({
    this.quandoComecouFaltaDeAr,
    this.perdeuOsSentidos,
    this.teveAbaloEmocional,
    this.usouAlcool,
    this.orientadoOuConfuso,
  });

  factory RC12Model.fromMap(Map<String, dynamic> map) {
    return RC12Model(
      quandoComecouFaltaDeAr: map['quandoComecouFaltaDeAr']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      teveAbaloEmocional: map['teveAbaloEmocional']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouFaltaDeAr': quandoComecouFaltaDeAr,
      'perdeuOsSentidos': perdeuOsSentidos,
      'teveAbaloEmocional': teveAbaloEmocional,
      'usouAlcool': usouAlcool,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}