import 'PerguntasEspecificasModel.dart';

class RC23Model implements PerguntasEspecificasModel {
  String? quandoComecou;

  RC23Model({
    this.quandoComecou,
  });

  factory RC23Model.fromMap(Map<String, dynamic> map) {
    return RC23Model(
      quandoComecou: map['quandoComecou']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecou': quandoComecou,
    }..removeWhere((key, value) => value == null);
  }
}