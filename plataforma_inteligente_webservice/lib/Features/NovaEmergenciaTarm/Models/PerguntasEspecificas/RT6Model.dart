import 'PerguntasEspecificasModel.dart';

class RT6Model implements PerguntasEspecificasModel {
  String? quandoFoiAQueda;
  String? deQueAltura;
  String? estaEmViaPublica;
  String? perdeuOsSentidos;
  String? bateuACabeca;
  String? apresentouConvulsaoPosQueda;
  String? orientadoOuConfuso;
  String? deformidadeNosBracosOuPernas;
  String? consegueDeambular;
  String? usouAlcool;

  RT6Model({
    this.quandoFoiAQueda,
    this.deQueAltura,
    this.estaEmViaPublica,
    this.perdeuOsSentidos,
    this.bateuACabeca,
    this.apresentouConvulsaoPosQueda,
    this.orientadoOuConfuso,
    this.deformidadeNosBracosOuPernas,
    this.consegueDeambular,
    this.usouAlcool,
  });

  factory RT6Model.fromMap(Map<String, dynamic> map) {
    return RT6Model(
      quandoFoiAQueda: map['quandoFoiAQueda']?.toString(),
      deQueAltura: map['deQueAltura']?.toString(),
      estaEmViaPublica: map['estaEmViaPublica']?.toString(),
      perdeuOsSentidos: map['perdeuOsSentidos']?.toString(),
      bateuACabeca: map['bateuACabeca']?.toString(),
      apresentouConvulsaoPosQueda:
          map['apresentouConvulsaoPosQueda']?.toString(),
      orientadoOuConfuso: map['orientadoOuConfuso']?.toString(),
      deformidadeNosBracosOuPernas:
          map['deformidadeNosBracosOuPernas']?.toString(),
      consegueDeambular: map['consegueDeambular']?.toString(),
      usouAlcool: map['usouAlcool']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'quandoFoiAQueda': quandoFoiAQueda,
      'deQueAltura': deQueAltura,
      'estaEmViaPublica': estaEmViaPublica,
      'perdeuOsSentidos': perdeuOsSentidos,
      'bateuACabeca': bateuACabeca,
      'apresentouConvulsaoPosQueda': apresentouConvulsaoPosQueda,
      'orientadoOuConfuso': orientadoOuConfuso,
      'deformidadeNosBracosOuPernas': deformidadeNosBracosOuPernas,
      'consegueDeambular': consegueDeambular,
      'usouAlcool': usouAlcool,
    }..removeWhere((key, value) => value == null);
  }
}