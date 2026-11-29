import 'PerguntasEspecificasModel.dart';

class RT10Model implements PerguntasEspecificasModel {
  String? quandoFoiOEpisodio;
  String? deformidadeNoTorax;
  String? temViscerasAparecendo;
  String? perdeuOsSentidos;
  String? convulsionou;

  RT10Model({
    this.quandoFoiOEpisodio,
    this.deformidadeNoTorax,
    this.temViscerasAparecendo,
    this.perdeuOsSentidos,
    this.convulsionou,
  });

  factory RT10Model.fromMap(Map<String, dynamic> map) {
    return RT10Model(
      quandoFoiOEpisodio: map['quandoFoiOEpisodio']?.toString(),
      deformidadeNoTorax: map['deformidadeNoTorax']?.toString(),
      temViscerasAparecendo: map['temViscerasAparecendo']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiOEpisodio': quandoFoiOEpisodio,
      'deformidadeNoTorax': deformidadeNoTorax,
      'temViscerasAparecendo': temViscerasAparecendo,
      'perdeuOsSentidos': perdeuOsSentidos,
      'convulsionou': convulsionou,
    }..removeWhere((key, value) => value == null);
  }
}