import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PerguntasEspecificas/PerguntasEspecificasModel.dart';

class NovaEmergenciaModel {
  String numeroEmergencia;
  
  // Dados da ocorrência
  String? nomeSolicitante;
  String telefoneSolicitante;
  TipoLigacao tipoLigacao;
  String municipio;
  String? bairro;
  String logradouro;
  String? numeroEndereco;
  String? avenidaProximaConhecida;
  String? pontoReferenciaAvenida;
  String pontoReferenciaLocal;
  String? descricaoOcorrencia;

  bool forteValenciaSocial;
  bool etiologiaPotencialmenteGrave;
  bool semiologiaPotencialmenteGrave;

  Apelidos apelido;

  // Dados do paciente
  String? falaDoPaciente;
  String? consegueFalar;
  String? mexeOsBracos;
  String? mexeAsPernas;
  String? estaSangrando;
  String? quantoOndeSangrando;
  String? respiracaoPaciente;
  String? estaComFaltaDeAr;
  String? corPeleNormal;
  String? peleQuenteOuFria;
  String? queixasAdicionais;

  // Perguntas específicas
  PerguntasEspecificasModel? perguntasEspecificas;

  NovaEmergenciaModel({
    required this.numeroEmergencia,
    this.nomeSolicitante,
    required this.telefoneSolicitante,
    required this.tipoLigacao,
    required this.municipio,
    this.bairro,
    required this.logradouro,
    this.numeroEndereco,
    this.avenidaProximaConhecida,
    this.pontoReferenciaAvenida,
    required this.pontoReferenciaLocal,
    this.descricaoOcorrencia,
    this.forteValenciaSocial = false,
    this.etiologiaPotencialmenteGrave = false,
    this.semiologiaPotencialmenteGrave = false,
    required this.apelido,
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
    this.perguntasEspecificas,
  });

}