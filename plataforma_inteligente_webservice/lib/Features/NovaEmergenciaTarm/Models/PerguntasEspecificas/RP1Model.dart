import 'PerguntasEspecificasModel.dart';

class RP1Model implements PerguntasEspecificasModel {
  String? quandoComecouFaltaDeAr;
  String? perdeuOsSentidos;

  RP1Model({
    this.quandoComecouFaltaDeAr,
    this.perdeuOsSentidos,
  });

  factory RP1Model.fromMap(Map<String, dynamic> map) {
    return RP1Model(
      quandoComecouFaltaDeAr:
          map['quandoComecouFaltaDeAr']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouFaltaDeAr': quandoComecouFaltaDeAr,
      'perdeuOsSentidos': perdeuOsSentidos,
    }..removeWhere((key, value) => value == null);
  }
}