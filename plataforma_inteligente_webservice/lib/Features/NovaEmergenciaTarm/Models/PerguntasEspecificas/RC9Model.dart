import 'PerguntasEspecificasModel.dart';

class RC9Model implements PerguntasEspecificasModel {
  String? agressivoComOutros;
  String? perdeuOsSentidos;
  String? orientadoOuConfuso;
  String? agressivoComSi;

  String? tentouOuFalandoSeMatar;
  String? agitadoOuInquieto;
  String? estaSeAlimentando;

  String? usouAlcool;
  String? usouDrogas;
  String? temDoencaMental;
  String? qualDoenca;

  RC9Model({
    this.agressivoComOutros,
    this.perdeuOsSentidos,
    this.orientadoOuConfuso,
    this.agressivoComSi,
    this.tentouOuFalandoSeMatar,
    this.agitadoOuInquieto,
    this.estaSeAlimentando,
    this.usouAlcool,
    this.usouDrogas,
    this.temDoencaMental,
    this.qualDoenca,
  });

  factory RC9Model.fromMap(Map<String, dynamic> map) {
    return RC9Model(
      agressivoComOutros: map['agressivoComOutros']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      agressivoComSi: map['agressivoComSi']?.toString(),
      tentouOuFalandoSeMatar: map['tentouOuFalandoSeMatar']?.toString(),
      agitadoOuInquieto: map['agitadoOuInquieto']?.toString(),
      estaSeAlimentando: map['estaSeAlimentando']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      usouDrogas: map['usouDrogas']?.toString(),
      temDoencaMental: map['temDoencaMental']?.toString(),
      qualDoenca: map['qualDoenca']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'agressivoComOutros': agressivoComOutros,
      'perdeuOsSentidos': perdeuOsSentidos,
      'orientadoOuConfuso': orientadoOuConfuso,
      'agressivoComSi': agressivoComSi,
      'tentouOuFalandoSeMatar': tentouOuFalandoSeMatar,
      'agitadoOuInquieto': agitadoOuInquieto,
      'estaSeAlimentando': estaSeAlimentando,
      'usouAlcool': usouAlcool,
      'usouDrogas': usouDrogas,
      'temDoencaMental': temDoencaMental,
      'qualDoenca': qualDoenca,
    }..removeWhere((key, value) => value == null);
  }
}