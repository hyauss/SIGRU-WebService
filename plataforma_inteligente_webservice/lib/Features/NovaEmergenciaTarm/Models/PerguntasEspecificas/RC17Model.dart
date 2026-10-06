import 'PerguntasEspecificasModel.dart';

class RC17Model implements PerguntasEspecificasModel {
  String? quandoComecouADor;
  String? jaSentiuIssoAntes;
  String? teveAbaloEmocional;
  String? estaComFebre;
  String? estaComDorNoCorpo;
  String? estaComVomito;

  RC17Model({
    this.quandoComecouADor,
    this.jaSentiuIssoAntes,
    this.teveAbaloEmocional,
    this.estaComFebre,
    this.estaComDorNoCorpo,
    this.estaComVomito,
  });

  factory RC17Model.fromMap(Map<String, dynamic> map) {
    return RC17Model(
      quandoComecouADor: map['quandoComecouADor']?.toString(),
      jaSentiuIssoAntes: map['jaSentiuIssoAntes']?.toString(),
      teveAbaloEmocional: map['teveAbaloEmocional']?.toString(),
      estaComFebre: map['estaComFebre']?.toString(),
      estaComDorNoCorpo: map['estaComDorNoCorpo']?.toString(),
      estaComVomito: map['estaComVomito']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouADor': quandoComecouADor,
      'jaSentiuIssoAntes': jaSentiuIssoAntes,
      'teveAbaloEmocional': teveAbaloEmocional,
      'estaComFebre': estaComFebre,
      'estaComDorNoCorpo': estaComDorNoCorpo,
      'estaComVomito': estaComVomito,
    }..removeWhere((key, value) => value == null);
  }
}