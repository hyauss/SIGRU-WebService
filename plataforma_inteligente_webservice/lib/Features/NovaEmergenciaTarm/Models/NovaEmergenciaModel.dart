import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PerguntasEspecificas/PerguntasEspecificasModel.dart';

class NovaEmergenciaModel {
  //Dados do Banco

  String id;
  DateTime? registradaEm;
  String numeroEmergencia;
  StatusEmergencia? status;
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

  String? gravidade;
  String? ambulanciaDesignadaMR;
  String? ambulanciaEmpenhadaRO;

  String? get gravidadeCalculada {
    if (gravidade != null && gravidade!.isNotEmpty) return gravidade;
    if (etiologiaPotencialmenteGrave || semiologiaPotencialmenteGrave) {
      return 'Grave';
    }
    if (forteValenciaSocial) {
      return 'Moderada';
    }
    return null;
  }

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
  List<PerguntaEspecificaModel>? perguntasEspecificas;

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
    this.status,
    this.gravidade,
    this.ambulanciaDesignadaMR,
    this.ambulanciaEmpenhadaRO,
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
      status: json['status'] is StatusEmergencia
          ? json['status'] as StatusEmergencia
          : StatusEmergencia.fromString(json['status'] as String?),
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
      gravidade: json['gravidade'] as String?,
      ambulanciaDesignadaMR: json['ambulanciaDesignadaMR'] as String?,
      ambulanciaEmpenhadaRO: json['ambulanciaEmpenhadaRO'] as String?,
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
      perguntasEspecificas: json['perguntasEspecificas'] != null
          ? (json['perguntasEspecificas'] is List
              ? (json['perguntasEspecificas'] as List).map((item) {
                  if (item is PerguntaEspecificaModel) return item;
                  if (item is Map<String, dynamic>) {
                    return PerguntaEspecificaModel.fromMap(item);
                  }
                  if (item is Map) {
                    return PerguntaEspecificaModel(
                      title: (item['title'] ?? item['titulo'] ?? '').toString(),
                      value: (item['value'] ?? item['valor'] ?? '').toString(),
                    );
                  }
                  return PerguntaEspecificaModel(title: '', value: item.toString());
                }).toList()
              : (json['perguntasEspecificas'] is Map
                  ? (json['perguntasEspecificas'] as Map).entries.map((e) {
                      return PerguntaEspecificaModel(
                        title: e.key.toString(),
                        value: e.value.toString(),
                      );
                    }).toList()
                  : null))
          : null,
    );
  }
}