import 'PerguntasEspecificasModel.dart';

class RC4Model implements PerguntasEspecificasModel {
  String? fazAlgumTratamento;
  String? usouAlcool;
  String? usouDrogas;
  String? tentouOuFalandoSeMatar;
  String? estaAgressivo;
  String? agitadoOuInquieto;
  String? perdeuOsSentidos;
  String? orientadoOuConfuso;

  RC4Model({
    this.fazAlgumTratamento,
    this.usouAlcool,
    this.usouDrogas,
    this.tentouOuFalandoSeMatar,
    this.estaAgressivo,
    this.agitadoOuInquieto,
    this.perdeuOsSentidos,
    this.orientadoOuConfuso,
  });

  factory RC4Model.fromMap(Map<String, dynamic> map) {
    return RC4Model(
      fazAlgumTratamento: map['fazAlgumTratamento']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      usouDrogas: map['usouDrogas']?.toString(),
      tentouOuFalandoSeMatar: map['tentouOuFalandoSeMatar']?.toString(),
      estaAgressivo: map['estaAgressivo']?.toString(),
      agitadoOuInquieto: map['agitadoOuInquieto']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'fazAlgumTratamento': fazAlgumTratamento,
      'usouAlcool': usouAlcool,
      'usouDrogas': usouDrogas,
      'tentouOuFalandoSeMatar': tentouOuFalandoSeMatar,
      'estaAgressivo': estaAgressivo,
      'agitadoOuInquieto': agitadoOuInquieto,
      'perdeuOsSentidos': perdeuOsSentidos,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}