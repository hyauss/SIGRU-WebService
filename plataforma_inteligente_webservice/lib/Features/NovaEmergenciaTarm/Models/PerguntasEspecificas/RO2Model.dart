import 'PerguntasEspecificasModel.dart';

class RO2Model implements PerguntasEspecificasModel {
  String? quantasGestacoesAnteriores;
  String? quantosPartosAnteriores;
  String? quantosAbortosAnteriores;
  String? tempoDeGravidez;
  String? estaAparecendoParteDoBebe;
  String? quantasCesareasPrevias;
  String? estaComContracao;
  String? quantasContracoes10Min;

  RO2Model({
    this.quantasGestacoesAnteriores,
    this.quantosPartosAnteriores,
    this.quantosAbortosAnteriores,
    this.tempoDeGravidez,
    this.estaAparecendoParteDoBebe,
    this.quantasCesareasPrevias,
    this.estaComContracao,
    this.quantasContracoes10Min,
  });

  factory RO2Model.fromMap(Map<String, dynamic> map) {
    return RO2Model(
      quantasGestacoesAnteriores:
          map['quantasGestacoesAnteriores']?.toString(),
      quantosPartosAnteriores:
          map['quantosPartosAnteriores']?.toString(),
      quantosAbortosAnteriores:
          map['quantosAbortosAnteriores']?.toString(),
      tempoDeGravidez: map['tempoDeGravidez']?.toString(),
      estaAparecendoParteDoBebe:
          map['estaAparecendoParteDoBebe']?.toString(),
      quantasCesareasPrevias:
          map['quantasCesareasPrevias']?.toString(),
      estaComContracao: map['estaComContracao']?.toString(),
      quantasContracoes10Min:
          map['quantasContracoes10Min']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quantasGestacoesAnteriores': quantasGestacoesAnteriores,
      'quantosPartosAnteriores': quantosPartosAnteriores,
      'quantosAbortosAnteriores': quantosAbortosAnteriores,
      'tempoDeGravidez': tempoDeGravidez,
      'estaAparecendoParteDoBebe': estaAparecendoParteDoBebe,
      'quantasCesareasPrevias': quantasCesareasPrevias,
      'estaComContracao': estaComContracao,
      'quantasContracoes10Min': quantasContracoes10Min,
    }..removeWhere((key, value) => value == null);
  }
}