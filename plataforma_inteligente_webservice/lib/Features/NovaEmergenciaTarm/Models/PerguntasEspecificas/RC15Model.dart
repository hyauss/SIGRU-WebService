import 'PerguntasEspecificasModel.dart';

class RC15Model implements PerguntasEspecificasModel {
  String? quandoComecouADor;
  String? comoEstaUrina;
  String? dorDeBarriga;
  String? houveTraumaLocal;
  String? comoEstaMovimentoESensibilidadeBracos;
  String? comoEstaMovimentoESensibilidadePernas;

  RC15Model({
    this.quandoComecouADor,
    this.comoEstaUrina,
    this.dorDeBarriga,
    this.houveTraumaLocal,
    this.comoEstaMovimentoESensibilidadeBracos,
    this.comoEstaMovimentoESensibilidadePernas,
  });

  factory RC15Model.fromMap(Map<String, dynamic> map) {
    return RC15Model(
      quandoComecouADor: map['quandoComecouADor']?.toString(),
      comoEstaUrina: map['comoEstaUrina']?.toString(),
      dorDeBarriga: map['dorDeBarriga']?.toString(),
      houveTraumaLocal: map['houveTraumaLocal']?.toString(),
      comoEstaMovimentoESensibilidadeBracos:
          map['comoEstaMovimentoESensibilidadeBracos']?.toString(),
      comoEstaMovimentoESensibilidadePernas:
          map['comoEstaMovimentoESensibilidadePernas']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouADor': quandoComecouADor,
      'comoEstaUrina': comoEstaUrina,
      'dorDeBarriga': dorDeBarriga,
      'houveTraumaLocal': houveTraumaLocal,
      'comoEstaMovimentoESensibilidadeBracos':
          comoEstaMovimentoESensibilidadeBracos,
      'comoEstaMovimentoESensibilidadePernas':
          comoEstaMovimentoESensibilidadePernas,
    }..removeWhere((key, value) => value == null);
  }
}