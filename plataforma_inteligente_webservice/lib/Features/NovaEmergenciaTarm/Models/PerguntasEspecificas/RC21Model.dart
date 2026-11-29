import 'PerguntasEspecificasModel.dart';

class RC21Model implements PerguntasEspecificasModel {
  String? perdeuOsSentidos;
  String? rostoEstaInchado;
  String? linguaEstaInchada;
  bool coceira;
  bool dor;

  RC21Model({
    this.perdeuOsSentidos,
    this.rostoEstaInchado,
    this.linguaEstaInchada,
    this.coceira = false,
    this.dor = false,
  });

  factory RC21Model.fromMap(Map<String, dynamic> map) {
    return RC21Model(
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      rostoEstaInchado: map['rostoEstaInchado']?.toString(),
      linguaEstaInchada: map['linguaEstaInchada']?.toString(),
      coceira: map['coceira'] == true,
      dor: map['dor'] == true,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'perdeuOsSentidos': perdeuOsSentidos,
      'rostoEstaInchado': rostoEstaInchado,
      'linguaEstaInchada': linguaEstaInchada,
      'coceira': coceira,
      'dor': dor,
    }..removeWhere((key, value) => value == null);
  }
}