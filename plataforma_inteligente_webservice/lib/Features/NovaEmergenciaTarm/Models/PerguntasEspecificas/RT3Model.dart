import 'PerguntasEspecificasModel.dart';

class RT3Model implements PerguntasEspecificasModel {
  String? haFogoOuFumaca;
  String? redeEletricaEstaAfetada;
  String? haRiscoDeDesabamento;
  String? haVazamentoDeAlgumaCoisa;

  RT3Model({
    this.haFogoOuFumaca,
    this.redeEletricaEstaAfetada,
    this.haRiscoDeDesabamento,
    this.haVazamentoDeAlgumaCoisa,
  });

  factory RT3Model.fromMap(Map<String, dynamic> map) {
    return RT3Model(
      haFogoOuFumaca: map['haFogoOuFumaca']?.toString(),
      redeEletricaEstaAfetada:
          map['redeEletricaEstaAfetada']?.toString(),
      haRiscoDeDesabamento: map['haRiscoDeDesabamento']?.toString(),
      haVazamentoDeAlgumaCoisa:
          map['haVazamentoDeAlgumaCoisa']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'haFogoOuFumaca': haFogoOuFumaca,
      'redeEletricaEstaAfetada': redeEletricaEstaAfetada,
      'haRiscoDeDesabamento': haRiscoDeDesabamento,
      'haVazamentoDeAlgumaCoisa': haVazamentoDeAlgumaCoisa,
    }..removeWhere((key, value) => value == null);
  }
}