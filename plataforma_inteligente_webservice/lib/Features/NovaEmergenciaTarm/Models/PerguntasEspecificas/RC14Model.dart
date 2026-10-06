import 'PerguntasEspecificasModel.dart';

class RC14Model implements PerguntasEspecificasModel {
  String? quandoComecouADor;
  String? consegueMexerACabeca;
  String? dorDeCabeca;
  String? luzIncomoda;
  String? tevePancadaNoPescoco;
  String? manchaVermelhaNoCorpo;
  String? ondeEstaAMancha;

  RC14Model({
    this.quandoComecouADor,
    this.consegueMexerACabeca,
    this.dorDeCabeca,
    this.luzIncomoda,
    this.tevePancadaNoPescoco,
    this.manchaVermelhaNoCorpo,
    this.ondeEstaAMancha,
  });

  factory RC14Model.fromMap(Map<String, dynamic> map) {
    return RC14Model(
      quandoComecouADor: map['quandoComecouADor']?.toString(),
      consegueMexerACabeca: map['consegueMexerACabeca']?.toString(),
      dorDeCabeca: map['dorDeCabeca']?.toString(),
      luzIncomoda: map['luzIncomoda']?.toString(),
      tevePancadaNoPescoco: map['tevePancadaNoPescoco']?.toString(),
      manchaVermelhaNoCorpo: map['manchaVermelhaNoCorpo']?.toString(),
      ondeEstaAMancha: map['ondeEstaAMancha']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouADor': quandoComecouADor,
      'consegueMexerACabeca': consegueMexerACabeca,
      'dorDeCabeca': dorDeCabeca,
      'luzIncomoda': luzIncomoda,
      'tevePancadaNoPescoco': tevePancadaNoPescoco,
      'manchaVermelhaNoCorpo': manchaVermelhaNoCorpo,
      'ondeEstaAMancha': ondeEstaAMancha,
    }..removeWhere((key, value) => value == null);
  }
}