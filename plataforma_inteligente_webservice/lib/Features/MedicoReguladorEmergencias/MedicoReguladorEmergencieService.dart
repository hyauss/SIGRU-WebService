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
          TipoAcaoMR acaoTipo;
          if (rawStatus == 'AGUARDANDO_DESPACHO') {
            // acaoTipo = TipoAcaoMR.definirConduta;
            acaoTipo = TipoAcaoMR.definirConduta;

          } else if (rawStatus == 'EM_ATENDIMENTO') {
            // final bool risco = (triagem?['etiologiaPotencialmenteGrave'] == true) ||
            //     (triagem?['semiologiaPotencialmenteGrave'] == true);
            // acaoTipo = risco ? TipoAcaoMR.riscoRelatado : TipoAcaoMR.finalizar;
            acaoTipo = TipoAcaoMR.definirConduta;
          } else {
            acaoTipo = TipoAcaoMR.regular;
          }

          return MedicoReguladorEmergenciaModel(
            id: id,
            numero: numero,
            apelido: apelido,
            tipoLigacao: tipoLigacao,
            status: status,
            hasCobrancaAlerta: hasCobrancaAlerta,
            acaoTipo: acaoTipo,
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

  // Histórico de Emergências (Mock do Service)
  Future<List<HistoricoEmergenciaModel>> fetchHistorico() async {
    await Future.delayed(const Duration(milliseconds: 300));

    return [
      HistoricoEmergenciaModel(
        id: '1',
        numero: '12345678911',
        apelido: '(RT1) Afogamento',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Desistência',
      ),
      HistoricoEmergenciaModel(
        id: '2',
        numero: '12345678910',
        apelido: 'Desistência: (RT1) Afogamento',
        tipoLigacao: 'DESISTÊNCIA',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '3',
        numero: '12345678917',
        apelido: 'Trote',
        tipoLigacao: 'TROTE',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '4',
        numero: '12345678912',
        apelido: '(RC7) Convulsão',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'MR orientou',
      ),
    ];
  }
}