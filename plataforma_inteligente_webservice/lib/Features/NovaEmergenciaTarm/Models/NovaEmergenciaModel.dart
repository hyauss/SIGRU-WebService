import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PerguntasEspecificas/PerguntasEspecificasModel.dart';

class NovaEmergenciaModel {
  //Dados do Banco

  String id;
  DateTime? registradaEm;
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
    required this.id,
    this.registradaEm,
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

  factory NovaEmergenciaModel.fromJson(Map<String, dynamic> json) {
    return NovaEmergenciaModel(
      id: json['id'] as String,
      numeroEmergencia: json['numeroEmergencia'] as String,
      nomeSolicitante: json['nomeSolicitante'] as String?,
      telefoneSolicitante: json['telefoneSolicitante'] as String,
      tipoLigacao: json['tipoLigacao'],
      municipio: json['municipio'] as String,
      bairro: json['bairro'] as String?,
      logradouro: json['logradouro'] as String,
      numeroEndereco: json['numeroEndereco'] as String?,
      avenidaProximaConhecida: json['avenidaProximaConhecida'] as String?,
      pontoReferenciaAvenida: json['pontoReferenciaAvenida'] as String?,
      pontoReferenciaLocal: json['pontoReferenciaLocal'] as String,
      descricaoOcorrencia: json['descricaoOcorrencia'] as String?,
      forteValenciaSocial: json['forteValenciaSocial'] as bool? ?? false,
      etiologiaPotencialmenteGrave:
          json['etiologiaPotencialmenteGrave'] as bool? ?? false,
      semiologiaPotencialmenteGrave:
          json['semiologiaPotencialmenteGrave'] as bool? ?? false,
      apelido: json['apelido'],
      falaDoPaciente: json['falaDoPaciente'] as String?,
      consegueFalar: json['consegueFalar'] as String?,
      mexeOsBracos: json['mexeOsBracos'] as String?,
      mexeAsPernas: json['mexeAsPernas'] as String?,
      estaSangrando: json['estaSangrando'] as String?,
      quantoOndeSangrando: json['quantoOndeSangrando'] as String?,
      respiracaoPaciente: json['respiracaoPaciente'] as String?,
      estaComFaltaDeAr: json['estaComFaltaDeAr'] as String?,
      corPeleNormal: json['corPeleNormal'] as String?,
      peleQuenteOuFria: json['peleQuenteOuFria'] as String?,
      queixasAdicionais: json['queixasAdicionais'] as String?,
    );
  }
}