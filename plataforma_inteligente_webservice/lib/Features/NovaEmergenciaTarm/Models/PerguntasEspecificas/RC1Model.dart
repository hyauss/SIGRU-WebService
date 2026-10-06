import 'PerguntasEspecificasModel.dart';

class RC1Model implements PerguntasEspecificasModel {
  String? quantoTempoFaz;
  String? teveAlgumDesmaio;
  String? convulsionou;
  String? bocaTorta;
  String? ladoCorpoDormente;
  String? jaTeveAvc;
  String? fazAlgumTratamento;

  RC1Model({
    this.quantoTempoFaz,
    this.teveAlgumDesmaio,
    this.convulsionou,
    this.bocaTorta,
    this.ladoCorpoDormente,
    this.jaTeveAvc,
    this.fazAlgumTratamento,
  });

  factory RC1Model.fromMap(Map<String, dynamic> map) {
    return RC1Model(
      quantoTempoFaz: map['quantoTempoFaz']?.toString(),
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
      bocaTorta: map['bocaTorta']?.toString(),
      ladoCorpoDormente: map['ladoCorpoDormente']?.toString(),
      jaTeveAvc: map['jaTeveAvc']?.toString(),
      fazAlgumTratamento: map['fazAlgumTratamento']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quantoTempoFaz': quantoTempoFaz,
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'convulsionou': convulsionou,
      'bocaTorta': bocaTorta,
      'ladoCorpoDormente': ladoCorpoDormente,
      'jaTeveAvc': jaTeveAvc,
      'fazAlgumTratamento': fazAlgumTratamento,
    }..removeWhere((key, value) => value == null);
  }
}