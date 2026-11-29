import 'PerguntasEspecificasModel.dart';

class RT4Model implements PerguntasEspecificasModel {
  String? quandoFoiOEpisodio;
  String? emQualParteDoCorpo;
  String? perdeuOsSentidos;
  String? convulsionou;
  String? orientadoOuConfuso;

  RT4Model({
    this.quandoFoiOEpisodio,
    this.emQualParteDoCorpo,
    this.perdeuOsSentidos,
    this.convulsionou,
    this.orientadoOuConfuso,
  });

  factory RT4Model.fromMap(Map<String, dynamic> map) {
    return RT4Model(
      quandoFoiOEpisodio: map['quandoFoiOEpisodio']?.toString(),
      emQualParteDoCorpo: map['emQualParteDoCorpo']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiOEpisodio': quandoFoiOEpisodio,
      'emQualParteDoCorpo': emQualParteDoCorpo,
      'perdeuOsSentidos': perdeuOsSentidos,
      'convulsionou': convulsionou,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}