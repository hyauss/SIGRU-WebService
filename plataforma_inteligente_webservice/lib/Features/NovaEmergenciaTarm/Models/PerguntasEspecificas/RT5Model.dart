import 'PerguntasEspecificasModel.dart';

class RT5Model implements PerguntasEspecificasModel {
  String? qualSubstanciaEQuantidade;
  String? haQuantoTempoIngeriu;
  String? perdeuOsSentidos;
  String? convulsionou;
  String? orientadoOuConfuso;
  String? temDoencaMental;
  String? qualDoenca;

  RT5Model({
    this.qualSubstanciaEQuantidade,
    this.haQuantoTempoIngeriu,
    this.perdeuOsSentidos,
    this.convulsionou,
    this.orientadoOuConfuso,
    this.temDoencaMental,
    this.qualDoenca,
  });

  factory RT5Model.fromMap(Map<String, dynamic> map) {
    return RT5Model(
      qualSubstanciaEQuantidade:
          map['qualSubstanciaEQuantidade']?.toString(),
      haQuantoTempoIngeriu: map['haQuantoTempoIngeriu']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      temDoencaMental: map['temDoencaMental']?.toString(),
      qualDoenca: map['qualDoenca']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'qualSubstanciaEQuantidade': qualSubstanciaEQuantidade,
      'haQuantoTempoIngeriu': haQuantoTempoIngeriu,
      'perdeuOsSentidos': perdeuOsSentidos,
      'convulsionou': convulsionou,
      'orientadoOuConfuso': orientadoOuConfuso,
      'temDoencaMental': temDoencaMental,
      'qualDoenca': qualDoenca,
    }..removeWhere((key, value) => value == null);
  }
}