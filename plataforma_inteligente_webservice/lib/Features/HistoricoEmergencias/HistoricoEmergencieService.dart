import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../DesingSystem/Core/ApiConfig.dart';
import '../../DesingSystem/Core/SecureStorage.dart';
import '../../DesingSystem/Models/HistoricoEmergenciaModel.dart';

class HistoricoEmergencieService {
  /// Busca o histórico de emergências encerradas direto da API do backend.
  Future<List<HistoricoEmergenciaModel>> fetchHistorico({bool forceEmpty = false}) async {
    if (forceEmpty) return [];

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
          final id = (item['id'] ?? '').toString();
          final numero = (item['numeroEmergencia'] ?? id).toString();
          final triagem = item['triagemTarm'] is Map ? item['triagemTarm'] as Map : null;
          final regulacao = item['regulacaoMedica'] is Map ? item['regulacaoMedica'] as Map : null;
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

          // Determinação do motivo de encerramento
          String motivo = 'Finalizado';

          if (rawStatus == 'ABANDONO_CENA') {
            motivo = 'Abandono de cena';
          } else if (rawStatus == 'ATENDIMENTO_REALIZADO') {
            motivo = 'Atendimento realizado';
          } else if (rawStatus == 'ATENDIDO_POR_OUTRO_ORGAO') {
            motivo = 'Atendido por outro órgão';
          } else if (rawStatus == 'DESISTENCIA') {
            motivo = 'Desistência';
          } else if (rawStatus == 'CANCELADA') {
            motivo = 'Cancelado';
          } else if (item['motivo'] != null &&
              item['motivo'].toString().trim().isNotEmpty) {
            motivo = item['motivo'].toString();
          } else if (regulacao?['motivoFinalizacao'] != null &&
              regulacao!['motivoFinalizacao'].toString().trim().isNotEmpty) {
            motivo = regulacao['motivoFinalizacao'].toString();
          } else if (regulacao?['precisaAmbulancia'] == false) {
            motivo = 'MR orientou';
          }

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
}