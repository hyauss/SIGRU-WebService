import 'PerguntasEspecificasModel.dart';

class RC20Model implements PerguntasEspecificasModel {
  String? teveAbaloEmocional;
  String? usouAlcool;
  String? convulsionou;

  RC20Model({
    this.teveAbaloEmocional,
    this.usouAlcool,
    this.convulsionou,
  });

  factory RC20Model.fromMap(Map<String, dynamic> map) {
    return RC20Model(
      teveAbaloEmocional: map['teveAbaloEmocional']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
      convulsionou: map['convulsionou']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'teveAbaloEmocional': teveAbaloEmocional,
      'usouAlcool': usouAlcool,
      'convulsionou': convulsionou,
    }..removeWhere((key, value) => value == null);
  }
}