import 'PerguntasEspecificasModel.dart';

class RC2Model implements PerguntasEspecificasModel {
  String? alergicoAQue;
  String? teveAlgumDesmaio;
  String? barulhoAoRespirar;
  String? comoEstaLinguaERosto;
  String? fazAlgumTratamento;

  RC2Model({
    this.alergicoAQue,
    this.teveAlgumDesmaio,
    this.barulhoAoRespirar,
    this.comoEstaLinguaERosto,
    this.fazAlgumTratamento,
  });

  factory RC2Model.fromMap(Map<String, dynamic> map) {
    return RC2Model(
      alergicoAQue: map['alergicoAQue']?.toString(),
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      barulhoAoRespirar: map['barulhoAoRespirar']?.toString(),
      comoEstaLinguaERosto: map['comoEstaLinguaERosto']?.toString(),
      fazAlgumTratamento: map['fazAlgumTratamento']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'alergicoAQue': alergicoAQue,
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'barulhoAoRespirar': barulhoAoRespirar,
      'comoEstaLinguaERosto': comoEstaLinguaERosto,
      'fazAlgumTratamento': fazAlgumTratamento,
    }..removeWhere((key, value) => value == null);
  }
}