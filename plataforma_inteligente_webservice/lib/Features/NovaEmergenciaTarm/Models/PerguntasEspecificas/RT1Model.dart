import 'PerguntasEspecificasModel.dart';

class RT1Model implements PerguntasEspecificasModel {
  String? mergulhouDeCabeca;
  String? houveTrauma;
  String? perdeuOsSentidos;
  String? espumaNaBoca;
  String? espumaNoNariz;

  RT1Model({
    this.mergulhouDeCabeca,
    this.houveTrauma,
    this.perdeuOsSentidos,
    this.espumaNaBoca,
    this.espumaNoNariz,
  });

  factory RT1Model.fromMap(Map<String, dynamic> map) {
    return RT1Model(
      mergulhouDeCabeca: map['mergulhouDeCabeca']?.toString(),
      houveTrauma: map['houveTrauma']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      espumaNaBoca: map['espumaNaBoca']?.toString(),
      espumaNoNariz: map['espumaNoNariz']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'mergulhouDeCabeca': mergulhouDeCabeca,
      'houveTrauma': houveTrauma,
      'perdeuOsSentidos': perdeuOsSentidos,
      'espumaNaBoca': espumaNaBoca,
      'espumaNoNariz': espumaNoNariz,
    }..removeWhere((key, value) => value == null);
  }
}