import 'PerguntasEspecificasModel.dart';

class RC24Model implements PerguntasEspecificasModel {
  String? quandoComecou;
  String? estavaDeCapaceteOuCinto;
  String? perdeuOsSentidos;
  String? temAlgumaDeformidade;
  String? temAlgumFerimento;
  String? ossoAparecendo;

  RC24Model({
    this.quandoComecou,
    this.estavaDeCapaceteOuCinto,
    this.perdeuOsSentidos,
    this.temAlgumaDeformidade,
    this.temAlgumFerimento,
    this.ossoAparecendo,
  });

  factory RC24Model.fromMap(Map<String, dynamic> map) {
    return RC24Model(
      quandoComecou: map['quandoComecou']?.toString(),
      estavaDeCapaceteOuCinto:
          map['estavaDeCapaceteOuCinto']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      temAlgumaDeformidade: map['temAlgumaDeformidade']?.toString(),
      temAlgumFerimento: map['temAlgumFerimento']?.toString(),
      ossoAparecendo: map['ossoAparecendo']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecou': quandoComecou,
      'estavaDeCapaceteOuCinto': estavaDeCapaceteOuCinto,
      'perdeuOsSentidos': perdeuOsSentidos,
      'temAlgumaDeformidade': temAlgumaDeformidade,
      'temAlgumFerimento': temAlgumFerimento,
      'ossoAparecendo': ossoAparecendo,
    }..removeWhere((key, value) => value == null);
  }
}