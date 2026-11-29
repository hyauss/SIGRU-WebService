import 'PerguntasEspecificasModel.dart';

class RC25Model implements PerguntasEspecificasModel {
  String? quandoComecou;
  String? comoEstaEnxergando;
  String? houveTraumaNoOlho;

  RC25Model({
    this.quandoComecou,
    this.comoEstaEnxergando,
    this.houveTraumaNoOlho,
  });

  factory RC25Model.fromMap(Map<String, dynamic> map) {
    return RC25Model(
      quandoComecou: map['quandoComecou']?.toString(),
      comoEstaEnxergando: map['comoEstaEnxergando']?.toString(),
      houveTraumaNoOlho: map['houveTraumaNoOlho']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecou': quandoComecou,
      'comoEstaEnxergando': comoEstaEnxergando,
      'houveTraumaNoOlho': houveTraumaNoOlho,
    }..removeWhere((key, value) => value == null);
  }
}