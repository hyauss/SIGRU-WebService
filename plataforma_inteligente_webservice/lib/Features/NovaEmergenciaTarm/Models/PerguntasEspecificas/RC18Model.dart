import 'PerguntasEspecificasModel.dart';

class RC18Model implements PerguntasEspecificasModel {
  String? teveAlgumDesmaio;
  String? corDoSangue;
  String? quandoIniciouSangramento;
  String? quantosEpisodios;
  String? teveSangramentosAnteriores;
  String? temCostumeDeBeber;
  String? fezesOuVomitoComSangue;
  String? quantidadeEncharcaUmaToalha;

  RC18Model({
    this.teveAlgumDesmaio,
    this.corDoSangue,
    this.quandoIniciouSangramento,
    this.quantosEpisodios,
    this.teveSangramentosAnteriores,
    this.temCostumeDeBeber,
    this.fezesOuVomitoComSangue,
    this.quantidadeEncharcaUmaToalha,
  });

  factory RC18Model.fromMap(Map<String, dynamic> map) {
    return RC18Model(
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      corDoSangue: map['corDoSangue']?.toString(),
      quandoIniciouSangramento: map['quandoIniciouSangramento']?.toString(),
      quantosEpisodios: map['quantosEpisodios']?.toString(),
      teveSangramentosAnteriores:
          map['teveSangramentosAnteriores']?.toString(),
      temCostumeDeBeber: map['temCostumeDeBeber']?.toString(),
      fezesOuVomitoComSangue: map['fezesOuVomitoComSangue']?.toString(),
      quantidadeEncharcaUmaToalha:
          map['quantidadeEncharcaUmaToalha']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'corDoSangue': corDoSangue,
      'quandoIniciouSangramento': quandoIniciouSangramento,
      'quantosEpisodios': quantosEpisodios,
      'teveSangramentosAnteriores': teveSangramentosAnteriores,
      'temCostumeDeBeber': temCostumeDeBeber,
      'fezesOuVomitoComSangue': fezesOuVomitoComSangue,
      'quantidadeEncharcaUmaToalha': quantidadeEncharcaUmaToalha,
    }..removeWhere((key, value) => value == null);
  }
}