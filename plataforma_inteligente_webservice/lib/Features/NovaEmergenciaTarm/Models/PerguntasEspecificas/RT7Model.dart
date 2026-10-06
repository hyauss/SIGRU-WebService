import 'PerguntasEspecificasModel.dart';

class RT7Model implements PerguntasEspecificasModel {
  String? quandoFoiOEpisodio;
  String? queimaduraOnde;
  String? formouBolhas;
  String? foiQueimadoPeloQue;
  String? houveQueda;
  String? perdeuOsSentidos;
  String? estavaEmAmbienteFechadoOuInalouFumaca;
  String? orientadoOuConfuso;

  RT7Model({
    this.quandoFoiOEpisodio,
    this.queimaduraOnde,
    this.formouBolhas,
    this.foiQueimadoPeloQue,
    this.houveQueda,
    this.perdeuOsSentidos,
    this.estavaEmAmbienteFechadoOuInalouFumaca,
    this.orientadoOuConfuso,
  });

  factory RT7Model.fromMap(Map<String, dynamic> map) {
    return RT7Model(
      quandoFoiOEpisodio: map['quandoFoiOEpisodio']?.toString(),
      queimaduraOnde: map['queimaduraOnde']?.toString(),
      formouBolhas: map['formouBolhas']?.toString(),
      foiQueimadoPeloQue: map['foiQueimadoPeloQue']?.toString(),
      houveQueda: map['houveQueda']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      estavaEmAmbienteFechadoOuInalouFumaca:
          map['estavaEmAmbienteFechadoOuInalouFumaca']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiOEpisodio': quandoFoiOEpisodio,
      'queimaduraOnde': queimaduraOnde,
      'formouBolhas': formouBolhas,
      'foiQueimadoPeloQue': foiQueimadoPeloQue,
      'houveQueda': houveQueda,
      'perdeuOsSentidos': perdeuOsSentidos,
      'estavaEmAmbienteFechadoOuInalouFumaca':
          estavaEmAmbienteFechadoOuInalouFumaca,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}