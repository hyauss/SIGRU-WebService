import 'PerguntasEspecificasModel.dart';

class RC3Model implements PerguntasEspecificasModel {
  String? teveAlgumDesmaio;
  String? costumaSentirFaltaDeAr;
  String? jaFezUsoMedicacaoFaltaDeAr;
  String? houveMelhoraComRemedio;
  String? fazAlgumTratamento;

  RC3Model({
    this.teveAlgumDesmaio,
    this.costumaSentirFaltaDeAr,
    this.jaFezUsoMedicacaoFaltaDeAr,
    this.houveMelhoraComRemedio,
    this.fazAlgumTratamento,
  });

  factory RC3Model.fromMap(Map<String, dynamic> map) {
    return RC3Model(
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      costumaSentirFaltaDeAr: map['costumaSentirFaltaDeAr']?.toString(),
      jaFezUsoMedicacaoFaltaDeAr:
          map['jaFezUsoMedicacaoFaltaDeAr']?.toString(),
      houveMelhoraComRemedio: map['houveMelhoraComRemedio']?.toString(),
      fazAlgumTratamento: map['fazAlgumTratamento']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'costumaSentirFaltaDeAr': costumaSentirFaltaDeAr,
      'jaFezUsoMedicacaoFaltaDeAr': jaFezUsoMedicacaoFaltaDeAr,
      'houveMelhoraComRemedio': houveMelhoraComRemedio,
      'fazAlgumTratamento': fazAlgumTratamento,
    }..removeWhere((key, value) => value == null);
  }
}