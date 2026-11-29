import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Models/HistoricoEmergenciaModel.dart';

import '../../DesingSystem/Core/ApiConfig.dart';
import '../../DesingSystem/Core/SecureStorage.dart';
import '../NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'MedicoReguladorEmergenciaModel.dart';

class MedicoReguladorEmergencieService {
  /// Busca as ocorrências ativas relevantes para a regulação médica.
  Future<List<MedicoReguladorEmergenciaModel>> fetchEmergenciasAtivas() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/medico-regulador');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        return list.map((item) {
          final id = (item['id'] ?? item['_id'] ?? '').toString();
          final numero = (item['numeroEmergencia'] ?? (id.length > 8 ? id.substring(id.length - 8) : id)).toString();
          final triagem = item['triagemTarm'] is Map ? item['triagemTarm'] as Map : null;
          final apelido = (triagem?['apelido'] ?? item['apelido'] ?? item['emergencyMotive'] ?? 'Não informado').toString();
          final tipoLigacao = (item['tipoLigacao'] ?? 'ATENDIMENTO').toString();
          final rawStatus = (item['status'] ?? '').toString().toUpperCase();

          final status = StatusEmergencia.fromString(rawStatus)?.label ?? 'Com o MR';
          final bool hasCobrancaAlerta = item['hasCobranca'] == true;

          // Determina a ação correspondente
          final bool triageCompleted = item['triageCompleted'] == true;

          final conclusionType = item['conclusionType']?.toString();

          final bool condutaDefinida =
              conclusionType != null && conclusionType.trim().isNotEmpty;

          TipoAcaoMR acaoTipo;

          if (rawStatus == 'RISCO_RELATADO') {
            acaoTipo = TipoAcaoMR.riscoRelatado;

          } else if (rawStatus == 'AGUARDANDO_FINALIZACAO') {
            acaoTipo = TipoAcaoMR.finalizar;

          } else if (rawStatus == 'COM_MR' || rawStatus == 'EM_REGULACAO') {
            acaoTipo = TipoAcaoMR.regular;

          } else if (rawStatus == 'EM_ATENDIMENTO' && triageCompleted && !condutaDefinida) {
            acaoTipo = TipoAcaoMR.definirConduta;

          } else {
            acaoTipo = TipoAcaoMR.nenhuma;
          }

          return MedicoReguladorEmergenciaModel(
            id: id,
            numero: numero,
            apelido: apelido,
            tipoLigacao: tipoLigacao,
            status: status,
            hasCobrancaAlerta: hasCobrancaAlerta,
            acaoTipo: acaoTipo,
            relatoRisco: item['reportInability']?.toString(),
          );
        }).toList();
      } else {
        throw Exception(
          'Erro ao buscar ocorrências para regulação: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha na comunicação com serviço de regulação médica: $e');
    }
  }

  /// Busca o histórico de emergências encerradas direto da API do backend.
  Future<List<HistoricoEmergenciaModel>> fetchHistorico() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/historico');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        final ocorrenciasPorId = {
          for (final item in list)
            if (item is Map && item['id'] != null)
              item['id'].toString(): item,
        };

        return list.map((item) {
          final id = (item['id'] ?? item['_id'] ?? '').toString();
          final numero = (item['numeroEmergencia'] ??
                  (id.length > 8 ? id.substring(id.length - 8) : id))
              .toString()
              .toUpperCase();

          final triagem = item['triagemTarm'] is Map ? item['triagemTarm'] as Map : null;
          final regulacao = item['regulacaoMedica'] is Map ? item['regulacaoMedica'] as Map : null;
          final cancelamento = item['cancelamento'] is Map ? item['cancelamento'] as Map : null;

          String apelido = (triagem?['apelido'] ??
                  item['apelido'] ??
                  item['emergencyMotive'] ??
                  'Não informado')
              .toString();

          final tipoLigacao = (item['tipoLigacao'] ?? 'ATENDIMENTO').toString();

          final isDesistencia =
              tipoLigacao.toUpperCase().contains('DESISTÊNCIA') ||
              tipoLigacao.toUpperCase().contains('DESISTENCIA');

          if (isDesistencia && item['ocorrenciaAssociadaId'] != null) {
            final original =
                ocorrenciasPorId[item['ocorrenciaAssociadaId'].toString()];

            if (original != null) {
              final triagemOriginal =
                  original['triagemTarm'] is Map
                      ? original['triagemTarm'] as Map
                      : null;

              final apelidoOriginal = (triagemOriginal?['apelido'] ??
                      original['apelido'] ??
                      original['emergencyMotive'] ??
                      'Não informado')
                  .toString();

              apelido = 'Desistência: $apelidoOriginal';
            }
          }

          final rawStatus = (item['status'] ?? '').toString().toUpperCase();

          // Formatação da data de encerramento
          DateTime? data = DateTime.tryParse(item['dataHoraFechamento']?.toString() ?? '') ??
              DateTime.tryParse(item['dataHoraAbertura']?.toString() ?? '');
          String encerradoEm = data != null
              ? '${data.hour.toString().padLeft(2, '0')}:${data.minute.toString().padLeft(2, '0')}:${data.second.toString().padLeft(2, '0')} ${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}'
              : 'Não registrado';

          // Determinação do motivo para o badge
          final motivo = _determinarMotivo(item, regulacao, cancelamento, rawStatus, tipoLigacao);

          return HistoricoEmergenciaModel(
            id: id,
            numero: numero,
            apelido: apelido,
            tipoLigacao: tipoLigacao,
            encerradoEm: encerradoEm,
            motivo: motivo,
          );
        }).toList();
      } else {
        throw Exception(
          'Erro ao buscar histórico de emergências: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha na comunicação ao buscar histórico de emergências: $e');
    }
  }

  /// Registra o acionamento de outro órgão e encerra a ocorrência.
  Future<void> finalizarRiscoRelatado({
    required String occurrenceId,
    required String orgaoAcionado,
    required String retornoOrgao,
  }) async {
    final token = await SecureStorage.getToken();

    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/${Uri.encodeComponent(occurrenceId)}/risco-relatado/finalizar',
    );

    final response = await http.patch(
      url,
      headers: {
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty)
          'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'orgaoAcionado': orgaoAcionado,
        'retornoOrgao': retornoOrgao,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(
        'Erro ao finalizar risco relatado: ${response.statusCode} - ${response.body}',
      );
    }
  }

  /// Finaliza uma ocorrência após a liberação da ambulância pelo RO.
  Future<void> finalizarAtendimento(String occurrenceId) async {
    final token = await SecureStorage.getToken();

    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/${Uri.encodeComponent(occurrenceId)}/finalizar-atendimento',
    );

    final response = await http.patch(
      url,
      headers: {
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty)
          'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Erro ao finalizar atendimento: ${response.statusCode} - ${response.body}',
      );
    }
  }

  String _determinarMotivo(
    dynamic item,
    Map? regulacao,
    Map? cancelamento,
    String rawStatus,
    String tipoLigacao,
  ) {
    final cancelamentoMotivo = cancelamento?['motivo']?.toString().trim();
    final explicitMotivo =
        (item is Map ? item['motivo'] : null) ?? regulacao?['motivoFinalizacao'];

    if (explicitMotivo != null && explicitMotivo.toString().trim().isNotEmpty) {
      final motivoStr = explicitMotivo.toString().trim();
      if (motivoStr ==
          'Solicitante foi apenas orientado por baixa gravidade da emergência') {
        return 'MR orientou';
      }
      return motivoStr;
    }

    if (cancelamentoMotivo != null && cancelamentoMotivo.isNotEmpty) {
      if (cancelamentoMotivo ==
          'Solicitante foi apenas orientado por baixa gravidade da emergência') {
        return 'MR orientou';
      }
      return 'Cancelado';
    }

    if (rawStatus == 'MR_ORIENTOU' || regulacao?['precisaAmbulancia'] == false) {
      return 'MR orientou';
    }
    if (rawStatus == 'ATENDIMENTO_REALIZADO') {
      return 'Atendimento realizado';
    }
    if (rawStatus == 'DESISTENCIA' ||
        tipoLigacao.toUpperCase().contains('DESISTÊNCIA') ||
        tipoLigacao.toUpperCase().contains('DESISTENCIA')) {
      return 'Desistência';
    }
    if (rawStatus == 'CANCELADA') {
      return 'Cancelado';
    }

    if (rawStatus == 'ATENDIDO_POR_OUTRO_ORGAO') {
      return 'Atendido por outro órgão';
    }

    return 'Finalizado';
  }
}