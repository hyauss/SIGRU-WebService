import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PatientModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PerguntasEspecificas/PerguntasEspecificasModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PerguntasEspecificas/PerguntasEspecificasFactory.dart';

import 'AtualizacaoOcorrenciaModel.dart';

class NovaEmergenciaModel {
  //Dados do Banco

  String id;
  String? ocorrenciaAssociadaId;
  final String? motivoAbandonoCena;
  DateTime? registradaEm;
  DateTime? finalizadaEm;
  String numeroEmergencia;
  StatusEmergencia? status;
  // Dados do cancelamento
  String? motivoCancelamento;
  String? motivoDesistencia;
  String? descricaoCancelamento;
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
  final int? quantidadeVitimas;

  bool forteValenciaSocial;
  bool etiologiaPotencialmenteGrave;
  bool semiologiaPotencialmenteGrave;
  String? get tresSFormatado {
    final opcoes = <String>[];

    if (forteValenciaSocial) {
        opcoes.add('Forte valência social');
    }

    if (etiologiaPotencialmenteGrave) {
        opcoes.add('Etiologia potencialmente grave');
    }

    if (semiologiaPotencialmenteGrave) {
        opcoes.add('Semiologia potencialmente grave');
    }

    return opcoes.isEmpty ? null : opcoes.join(', ');
  }

  String? gravidade;
  String? ambulanciaDesignadaMR;
  String? ambulanciaEmpenhadaRO;

  Apelidos? apelido;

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

  // Dados coletados pelo SAMU (Vítimas/Pacientes e Desfecho Móvel)
  List<PatientModel>? victims;
  String? hospitalEncaminhado;
  String? localizacaoHospital;
  String? tipoConclusao;
  String? observacoesSamu;
  String? motivoIncapacidade;
  DateTime? horarioPassagemCaso;

  // Dados do atendimento por outro órgão
  String? orgaoAcionado;
  String? retornoOrgao;

  String? get tipoConclusaoFormatado {
    if (tipoConclusao == null || tipoConclusao!.trim().isEmpty) return null;
    final str = tipoConclusao!.trim();
    final lower = str.toLowerCase();
    if (lower == 'hospitalvagazero' || lower.contains('vaga zero') || lower.contains('vagazero')) {
      return 'Hospital (Vaga Zero)';
    }
    if (lower == 'hospitalvaganormal' || lower.contains('vaga normal') || lower.contains('vaganormal') || lower.contains('transporte')) {
      return 'Hospital (Vaga Normal)';
    }
    if (lower == 'inplace' || lower.contains('local')) {
      return 'Atendimento no Local';
    }
    return str;
  }

  bool get temDadosSamu {
    return victims != null && victims!.isNotEmpty;
  }
  
  // Atualizações registradas em cobranças do TARM
  List<AtualizacaoOcorrenciaModel> atualizacoes;

  NovaEmergenciaModel({
    required this.id,
    this.ocorrenciaAssociadaId,
    this.registradaEm,
    this.finalizadaEm,
    required this.numeroEmergencia,
    this.motivoCancelamento,
    this.motivoDesistencia,
    this.descricaoCancelamento,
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
    this.apelido,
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
    this.victims,
    this.hospitalEncaminhado,
    this.localizacaoHospital,
    this.tipoConclusao,
    this.observacoesSamu,
    this.motivoIncapacidade,
    this.horarioPassagemCaso,
    this.atualizacoes = const [],
    this.quantidadeVitimas,
    this.orgaoAcionado,
    this.retornoOrgao,
    this.motivoAbandonoCena,
  });

  factory NovaEmergenciaModel.fromJson(Map<String, dynamic> json) {
    final solicitante = json['solicitante'] is Map ? json['solicitante'] as Map : null;
    final localizacao = json['localizacao'] is Map ? json['localizacao'] as Map : null;
    final triagem = json['triagemTarm'] is Map ? json['triagemTarm'] as Map : null;
    final regulacao = json['regulacaoMedica'] is Map ? json['regulacaoMedica'] as Map : null;
    final despacho = json['despacho'] is Map ? json['despacho'] as Map : null;
    final riscoRelatado = json['riscoRelatado'] is Map ? json['riscoRelatado'] as Map : null;

    final cancelamento = json['cancelamento'] is Map ? json['cancelamento'] as Map : null;

    final id = (json['id'] ?? '').toString();
    final numeroEmergencia = (json['numeroEmergencia'] ??
        (id.length > 8 ? id.substring(id.length - 8) : id)).toString();

    // Tipo de Ligação
    final rawTipo = (json['tipoLigacao'])?.toString();
    final tipoLigacao = TipoLigacao.fromString(rawTipo) ?? TipoLigacao.atendimento;

    // Apelido
    final rawApelido = (triagem?['apelido'] ?? json['apelido'] ?? json['emergencyMotive'])?.toString();
    final apelido = Apelidos.fromString(rawApelido);

    // Status
    final status = json['status'] is StatusEmergencia
        ? json['status'] as StatusEmergencia
        : StatusEmergencia.fromString(json['status']?.toString());

    // Perguntas específicas
    final rawPerguntas =
    json['perguntasEspecificas'] ?? triagem?['respostasEspecificas'];

    PerguntasEspecificasModel? perguntas;

    if (rawPerguntas is Map) {
      perguntas = PerguntasEspecificasFactory.fromMap(
        apelido,
        Map<String, dynamic>.from(rawPerguntas),
      );
    }

    // Dados coletados pelo SAMU (Vítimas/Pacientes e Desfecho Móvel)
    final atendimentoMovel = json['atendimentoMovel'] is Map ? json['atendimentoMovel'] as Map : null;
    final rawVictims = json['victims'] ?? atendimentoMovel?['victims'];
    List<PatientModel>? victims;
    if (rawVictims is List && rawVictims.isNotEmpty) {
      victims = rawVictims
          .whereType<Map>()
          .map((v) => PatientModel.fromJson(Map<String, dynamic>.from(v)))
          .toList();
    }

    final hospitalEncaminhado =
        (json['hospital'] ?? atendimentoMovel?['hospital'])?.toString();
    final localizacaoHospital =
        (json['hospitalLocation'] ?? atendimentoMovel?['hospitalLocation'])
            ?.toString();
    final tipoConclusao =
        (json['conclusionType'] ?? atendimentoMovel?['conclusionType'])
            ?.toString();
    final observacoesSamu =
        (atendimentoMovel?['observations'] ?? json['observacoesSamu'])
            ?.toString();
    final motivoIncapacidade =
        (json['reportInability'] ?? atendimentoMovel?['reportInability'])
            ?.toString();

    final rawAtualizacoes = json['atualizacoes'];

    final atualizacoes = rawAtualizacoes is List
        ? rawAtualizacoes
            .whereType<Map>()
            .map(
              (item) => AtualizacaoOcorrenciaModel.fromJson(
                Map<String, dynamic>.from(item),
              ),
            )
            .toList()
        : <AtualizacaoOcorrenciaModel>[];

    return NovaEmergenciaModel(
      id: id,
      ocorrenciaAssociadaId: json['ocorrenciaAssociadaId']?.toString(),
      numeroEmergencia: numeroEmergencia,
      status: status,
      nomeSolicitante: (solicitante?['nome'] ?? json['nomeSolicitante'])?.toString(),
      telefoneSolicitante: (solicitante?['telefone'] ?? json['telefoneSolicitante'] ?? '').toString(),
      tipoLigacao: tipoLigacao,
      municipio: (localizacao?['municipio'] ?? localizacao?['cidade'] ?? json['municipio'] ?? '').toString(),
      bairro: (localizacao?['bairro'] ?? json['bairro'])?.toString(),
      logradouro: (localizacao?['logradouro'] ?? localizacao?['endereco'] ?? json['logradouro'] ?? json['address'] ?? '').toString(),
      numeroEndereco: (localizacao?['numero'] ?? json['numeroEndereco'])?.toString(),
      avenidaProximaConhecida: (localizacao?['avenidaProxima'] ?? json['avenidaProximaConhecida'])?.toString(),
      pontoReferenciaAvenida: (localizacao?['referenciaAvenida'] ?? json['pontoReferenciaAvenida'])?.toString(),
      pontoReferenciaLocal: (localizacao?['referenciaLocal'] ?? localizacao?['referencia'] ?? json['pontoReferenciaLocal'] ?? '').toString(),
      descricaoOcorrencia: (triagem?['descricaoOcorrencia'] ?? json['descricaoOcorrencia'] ?? json['observations'])?.toString(),
      forteValenciaSocial: (triagem?['forteValenciaSocial'] ?? json['forteValenciaSocial']) == true ||
          (triagem?['forteValenciaSocial'] ?? json['forteValenciaSocial'])?.toString().toLowerCase() == 'true',
      etiologiaPotencialmenteGrave: (triagem?['etiologiaPotencialmenteGrave'] ?? json['etiologiaPotencialmenteGrave']) == true ||
          (triagem?['etiologiaPotencialmenteGrave'] ?? json['etiologiaPotencialmenteGrave'])?.toString().toLowerCase() == 'true',
      semiologiaPotencialmenteGrave: (triagem?['semiologiaPotencialmenteGrave'] ?? json['semiologiaPotencialmenteGrave']) == true ||
          (triagem?['semiologiaPotencialmenteGrave'] ?? json['semiologiaPotencialmenteGrave'])?.toString().toLowerCase() == 'true',
      gravidade: (regulacao?['classificacaoRisco'] ?? json['gravidade'])?.toString(),
      ambulanciaDesignadaMR: (regulacao?['tipoAmbulancia'] ?? json['ambulanciaDesignadaMR'])?.toString(),
      ambulanciaEmpenhadaRO: (despacho?['ambulanciaId'] ?? json['ambulanciaEmpenhadaRO'] ?? json['ambulanceID'])?.toString(),
      apelido: apelido,
      falaDoPaciente: (triagem?['falaDoPaciente'] ?? json['falaDoPaciente'])?.toString(),
      consegueFalar: (triagem?['consegueFalar'] ?? json['consegueFalar'])?.toString(),
      mexeOsBracos: (triagem?['mexeOsBracos'] ?? json['mexeOsBracos'])?.toString(),
      mexeAsPernas: (triagem?['mexeAsPernas'] ?? json['mexeAsPernas'])?.toString(),
      estaSangrando: (triagem?['estaSangrando'] ?? json['estaSangrando'])?.toString(),
      quantoOndeSangrando: (triagem?['quantoOndeSangrando'] ?? json['quantoOndeSangrando'])?.toString(),
      respiracaoPaciente: (triagem?['respiracaoPaciente'] ?? json['respiracaoPaciente'])?.toString(),
      estaComFaltaDeAr: (triagem?['estaComFaltaDeAr'] ?? json['estaComFaltaDeAr'])?.toString(),
      corPeleNormal: (triagem?['corPeleNormal'] ?? json['corPeleNormal'])?.toString(),
      peleQuenteOuFria: (triagem?['peleQuenteOuFria'] ?? json['peleQuenteOuFria'])?.toString(),
      queixasAdicionais: (triagem?['queixasAdicionais'] ?? json['queixasAdicionais'])?.toString(),
      perguntasEspecificas: perguntas,
      victims: victims,
      hospitalEncaminhado: hospitalEncaminhado,
      localizacaoHospital: localizacaoHospital,
      tipoConclusao: tipoConclusao,
      observacoesSamu: observacoesSamu,
      motivoIncapacidade: motivoIncapacidade,
      orgaoAcionado: riscoRelatado?['orgaoAcionado']?.toString(),
      retornoOrgao: riscoRelatado?['retornoOrgao']?.toString(),
      registradaEm: json['dataHoraAbertura'] != null
          ? DateTime.tryParse(json['dataHoraAbertura'].toString())
          : (json['timeOfOccurrence'] != null
              ? DateTime.tryParse(json['timeOfOccurrence'].toString())
              : null),
      finalizadaEm: json['dataHoraFechamento'] != null ? DateTime.tryParse(json['dataHoraFechamento'].toString()) : null,
      atualizacoes: atualizacoes,
      horarioPassagemCaso: json['horarioPassagemCaso'] != null
        ? DateTime.parse(json['horarioPassagemCaso'])
        : null,
      motivoCancelamento: cancelamento?['motivo']?.toString(),
      motivoDesistencia: json['motivoDesistencia']?.toString(),
      descricaoCancelamento: cancelamento?['descricao']?.toString(),
      quantidadeVitimas: int.tryParse(
        json['triagemTarm']?['quantidadeVitimas']?.toString() ?? '',
      ),
      motivoAbandonoCena: json['motivoAbandonoCena']?.toString(),
    );
  }

  List<AtualizacaoCampoMr> atualizacoesDoCampo(String nomeCampo) {
    final resultado = <AtualizacaoCampoMr>[];

    for (final atualizacao in atualizacoes) {
      for (final campo in atualizacao.campos) {
        if (campo.campo == nomeCampo) {
          resultado.add(
            AtualizacaoCampoMr(
              origem: atualizacao.origem,
              dataHora: atualizacao.dataHora,
              valor: campo.valor,
            ),
          );
        }
      }
    }

    resultado.sort((a, b) {
      if (a.dataHora == null && b.dataHora == null) return 0;
      if (a.dataHora == null) return 1;
      if (b.dataHora == null) return -1;

      return a.dataHora!.compareTo(b.dataHora!);
    });

    return resultado;
  }
}