import 'PerguntasEspecificasModel.dart';

class RT9Model implements PerguntasEspecificasModel {
  String? quandoFoiOEpisodio;
  String? estaEmViaPublica;
  String? estavaDeCapaceteOuCinto;
  String? perdeuOsSentidos;
  String? sangramentoNoOuvido;
  String? convulsionou;
  String? sangramentoNoNariz;
  String? comoEstaoBracosEPernas;
  String? orientadoOuConfuso;

  RT9Model({
    this.quandoFoiOEpisodio,
    this.estaEmViaPublica,
    this.estavaDeCapaceteOuCinto,
    this.perdeuOsSentidos,
    this.sangramentoNoOuvido,
    this.convulsionou,
    this.sangramentoNoNariz,
    this.comoEstaoBracosEPernas,
    this.orientadoOuConfuso,
  });

  factory RT9Model.fromMap(Map<String, dynamic> map) {
    return RT9Model(
      quandoFoiOEpisodio: map['quandoFoiOEpisodio']?.toString(),
      estaEmViaPublica: map['estaEmViaPublica']?.toString(),
      estavaDeCapaceteOuCinto:
          map['estavaDeCapaceteOuCinto']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      sangramentoNoOuvido: map['sangramentoNoOuvido']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
      sangramentoNoNariz: map['sangramentoNoNariz']?.toString(),
      comoEstaoBracosEPernas:
          map['comoEstaoBracosEPernas']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiOEpisodio': quandoFoiOEpisodio,
      'estaEmViaPublica': estaEmViaPublica,
      'estavaDeCapaceteOuCinto': estavaDeCapaceteOuCinto,
      'perdeuOsSentidos': perdeuOsSentidos,
      'sangramentoNoOuvido': sangramentoNoOuvido,
      'convulsionou': convulsionou,
      'sangramentoNoNariz': sangramentoNoNariz,
      'comoEstaoBracosEPernas': comoEstaoBracosEPernas,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}