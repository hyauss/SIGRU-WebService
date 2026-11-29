import 'PerguntasEspecificasModel.dart';

class RC22Model implements PerguntasEspecificasModel {
  String? dorToracica;
  String? teveAbaloEmocional;
  String? perdeuOsSentidos;
  String? doencaNoCoracao;
  String? usouAlcool;
  String? quantoTempoSemAlcool;
  String? usouDrogas;
  String? quantoTempoSemDrogas;

  RC22Model({
    this.dorToracica,
    this.teveAbaloEmocional,
    this.perdeuOsSentidos,
    this.doencaNoCoracao,
    this.usouAlcool,
    this.quantoTempoSemAlcool,
    this.usouDrogas,
    this.quantoTempoSemDrogas,
  });

  factory RC22Model.fromMap(Map<String, dynamic> map) {
    return RC22Model(
      dorToracica: map['dorToracica']?.toString(),
      teveAbaloEmocional: map['teveAbaloEmocional']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      doencaNoCoracao: map['doencaNoCoracao']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      quantoTempoSemAlcool: map['quantoTempoSemAlcool']?.toString(),
      usouDrogas: map['usouDrogas']?.toString(),
      quantoTempoSemDrogas: map['quantoTempoSemDrogas']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'dorToracica': dorToracica,
      'teveAbaloEmocional': teveAbaloEmocional,
      'perdeuOsSentidos': perdeuOsSentidos,
      'doencaNoCoracao': doencaNoCoracao,
      'usouAlcool': usouAlcool,
      'quantoTempoSemAlcool': quantoTempoSemAlcool,
      'usouDrogas': usouDrogas,
      'quantoTempoSemDrogas': quantoTempoSemDrogas,
    }..removeWhere((key, value) => value == null);
  }
}