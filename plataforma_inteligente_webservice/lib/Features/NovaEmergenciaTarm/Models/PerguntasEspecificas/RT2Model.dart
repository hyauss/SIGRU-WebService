import 'PerguntasEspecificasModel.dart';

class RT2Model implements PerguntasEspecificasModel {
  String? quandoFoiOEpisodio;
  String? usouAlcool;
  String? traumaNaCabeca;
  String? deformidadeNosBracosOuPernas;
  String? perdeuOsSentidos;
  String? convulsionou;
  String? orientadoOuConfuso;

  RT2Model({
    this.quandoFoiOEpisodio,
    this.usouAlcool,
    this.traumaNaCabeca,
    this.deformidadeNosBracosOuPernas,
    this.perdeuOsSentidos,
    this.convulsionou,
    this.orientadoOuConfuso,
  });

  factory RT2Model.fromMap(Map<String, dynamic> map) {
    return RT2Model(
      quandoFoiOEpisodio: map['quandoFoiOEpisodio']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      traumaNaCabeca: map['traumaNaCabeca']?.toString(),
      deformidadeNosBracosOuPernas:
          map['deformidadeNosBracosOuPernas']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiOEpisodio': quandoFoiOEpisodio,
      'usouAlcool': usouAlcool,
      'traumaNaCabeca': traumaNaCabeca,
      'deformidadeNosBracosOuPernas': deformidadeNosBracosOuPernas,
      'perdeuOsSentidos': perdeuOsSentidos,
      'convulsionou': convulsionou,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}