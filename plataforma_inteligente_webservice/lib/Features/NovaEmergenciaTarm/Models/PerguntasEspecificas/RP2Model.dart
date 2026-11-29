import 'PerguntasEspecificasModel.dart';

class RP2Model implements PerguntasEspecificasModel {
  String? quandoComecouADor;
  String? fezesOuVomitoComSangue;
  String? estaComFebre;

  RP2Model({
    this.quandoComecouADor,
    this.fezesOuVomitoComSangue,
    this.estaComFebre,
  });

  factory RP2Model.fromMap(Map<String, dynamic> map) {
    return RP2Model(
      quandoComecouADor: map['quandoComecouADor']?.toString(),
      fezesOuVomitoComSangue:
          map['fezesOuVomitoComSangue']?.toString(),
      estaComFebre: map['estaComFebre']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoComecouADor': quandoComecouADor,
      'fezesOuVomitoComSangue': fezesOuVomitoComSangue,
      'estaComFebre': estaComFebre,
    }..removeWhere((key, value) => value == null);
  }
}