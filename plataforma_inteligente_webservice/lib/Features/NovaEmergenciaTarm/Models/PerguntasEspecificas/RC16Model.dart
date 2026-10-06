import 'PerguntasEspecificasModel.dart';

class RC16Model implements PerguntasEspecificasModel {
  String? quandoComecouADor;
  String? corDaPeleDosTesticulos;
  String? temColica;

  RC16Model({
    this.quandoComecouADor,
    this.corDaPeleDosTesticulos,
    this.temColica,
  });

  factory RC16Model.fromMap(Map<String, dynamic> map) {
    return RC16Model(
      quandoComecouADor: map['quandoComecouADor']?.toString(),
      corDaPeleDosTesticulos: map['corDaPeleDosTesticulos']?.toString(),
      temColica: map['temColica']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouADor': quandoComecouADor,
      'corDaPeleDosTesticulos': corDaPeleDosTesticulos,
      'temColica': temColica,
    }..removeWhere((key, value) => value == null);
  }
}