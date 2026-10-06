import 'PerguntasEspecificasModel.dart';

class RT8Model implements PerguntasEspecificasModel {
  String? quandoFoiOEpisodio;
  String? estaEmViaPublica;
  String? estavaDeCapaceteOuCinto;
  String? deformidadeNosBracosOuPernas;
  String? perdeuOsSentidos;
  String? bateuACabeca;
  String? orientadoOuConfuso;

  RT8Model({
    this.quandoFoiOEpisodio,
    this.estaEmViaPublica,
    this.estavaDeCapaceteOuCinto,
    this.deformidadeNosBracosOuPernas,
    this.perdeuOsSentidos,
    this.bateuACabeca,
    this.orientadoOuConfuso,
  });

  factory RT8Model.fromMap(Map<String, dynamic> map) {
    return RT8Model(
      quandoFoiOEpisodio: map['quandoFoiOEpisodio']?.toString(),
      estaEmViaPublica: map['estaEmViaPublica']?.toString(),
      estavaDeCapaceteOuCinto:
          map['estavaDeCapaceteOuCinto']?.toString(),
      deformidadeNosBracosOuPernas:
          map['deformidadeNosBracosOuPernas']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      bateuACabeca: map['bateuACabeca']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiOEpisodio': quandoFoiOEpisodio,
      'estaEmViaPublica': estaEmViaPublica,
      'estavaDeCapaceteOuCinto': estavaDeCapaceteOuCinto,
      'deformidadeNosBracosOuPernas': deformidadeNosBracosOuPernas,
      'perdeuOsSentidos': perdeuOsSentidos,
      'bateuACabeca': bateuACabeca,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}