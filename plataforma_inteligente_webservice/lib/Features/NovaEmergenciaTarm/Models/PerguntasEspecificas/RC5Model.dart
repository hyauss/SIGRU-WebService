import 'PerguntasEspecificasModel.dart';

class RC5Model implements PerguntasEspecificasModel {
  String? fazAlgumTratamento;
  String? usouAlcool;
  String? usouDrogas;
  String? quantoTempoFaz;
  String? deformidadeNosBracosOuPernas;
  String? teveAlgumDesmaio;
  String? traumaNaCabeca;
  String? orientadoOuConfuso;

  RC5Model({
    this.fazAlgumTratamento,
    this.usouAlcool,
    this.usouDrogas,
    this.quantoTempoFaz,
    this.deformidadeNosBracosOuPernas,
    this.teveAlgumDesmaio,
    this.traumaNaCabeca,
    this.orientadoOuConfuso,
  });

  factory RC5Model.fromMap(Map<String, dynamic> map) {
    return RC5Model(
      fazAlgumTratamento: map['fazAlgumTratamento']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      usouDrogas: map['usouDrogas']?.toString(),
      quantoTempoFaz: map['quantoTempoFaz']?.toString(),
      deformidadeNosBracosOuPernas:
          map['deformidadeNosBracosOuPernas']?.toString(),
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      traumaNaCabeca: map['traumaNaCabeca']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'fazAlgumTratamento': fazAlgumTratamento,
      'usouAlcool': usouAlcool,
      'usouDrogas': usouDrogas,
      'quantoTempoFaz': quantoTempoFaz,
      'deformidadeNosBracosOuPernas': deformidadeNosBracosOuPernas,
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'traumaNaCabeca': traumaNaCabeca,
      'orientadoOuConfuso': orientadoOuConfuso,
    }..removeWhere((key, value) => value == null);
  }
}