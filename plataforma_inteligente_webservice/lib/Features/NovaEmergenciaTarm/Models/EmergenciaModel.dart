class EmergenciaModel {
  final String telefoneSolicitante;
  final String apelido;
  final String logradouro;

  final String? falaDoPaciente;
  final String? consegueFalar;
  final String? mexeOsBracos;
  final String? mexeAsPernas;
  final String? estaSangrando;
  final String? quantoOndeSangrando;
  final String? respiracaoPaciente;
  final String? estaComFaltaDeAr;
  final String? corPeleNormal;
  final String? peleQuenteOuFria;
  final String? queixasAdicionais;

  EmergenciaModel({
    required this.telefoneSolicitante,
    required this.apelido,
    required this.logradouro,
    this.falaDoPaciente,
    this.consegueFalar,
    this.mexeOsBracos,
    this.mexeAsPernas,
    this.estaSangrando,
    this.quantoOndeSangrando,
    this.respiracaoPaciente,
    this.estaComFaltaDeAr,
    this.corPeleNormal,
    this.peleQuenteOuFria,
    this.queixasAdicionais,
  });
}