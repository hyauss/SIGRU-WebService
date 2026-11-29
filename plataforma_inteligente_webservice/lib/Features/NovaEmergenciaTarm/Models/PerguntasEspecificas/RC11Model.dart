import 'PerguntasEspecificasModel.dart';

class RC11Model implements PerguntasEspecificasModel {
  String? quantasVezes;
  String? teveAlgumDesmaio;
  String? urinouHoje;
  String? consegueAndar;

  String? fezesOuVomitoComSangue;
  String? senteAlgumaDor;
  String? queDorEstaSentindo;

  RC11Model({
    this.quantasVezes,
    this.teveAlgumDesmaio,
    this.urinouHoje,
    this.consegueAndar,
    this.fezesOuVomitoComSangue,
    this.senteAlgumaDor,
    this.queDorEstaSentindo,
  });

  factory RC11Model.fromMap(Map<String, dynamic> map) {
    return RC11Model(
      quantasVezes: map['quantasVezes']?.toString(),
      teveAlgumDesmaio: map['teveAlgumDesmaio']?.toString(),
      urinouHoje: map['urinouHoje']?.toString(),
      consegueAndar: map['consegueAndar']?.toString(),
      fezesOuVomitoComSangue: map['fezesOuVomitoComSangue']?.toString(),
      senteAlgumaDor: map['senteAlgumaDor']?.toString(),
      queDorEstaSentindo: map['queDorEstaSentindo']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quantasVezes': quantasVezes,
      'teveAlgumDesmaio': teveAlgumDesmaio,
      'urinouHoje': urinouHoje,
      'consegueAndar': consegueAndar,
      'fezesOuVomitoComSangue': fezesOuVomitoComSangue,
      'senteAlgumaDor': senteAlgumaDor,
      'queDorEstaSentindo': queDorEstaSentindo,
    }..removeWhere((key, value) => value == null);
  }
}