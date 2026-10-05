import 'dart:convert';
import 'package:http/http.dart' as http;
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
          final id = (item['id'] ?? '').toString();
          final numero = (item['numeroEmergencia'] ?? id).toString();
          final triagem = item['triagemTarm'] is Map ? item['triagemTarm'] as Map : null;
          final apelido = (triagem?['apelido'] ?? item['apelido'] ?? item['emergencyMotive'] ?? 'Não informado').toString();
          final tipoLigacao = (item['tipoLigacao'] ?? 'ATENDIMENTO').toString();
          final rawStatus = (item['status'] ?? '').toString().toUpperCase();

          final status = StatusEmergencia.fromString(rawStatus)?.label ?? 'Com o MR';
          final bool hasCobrancaAlerta = tipoLigacao.toUpperCase().contains('COBRANÇA') ||
              tipoLigacao.toUpperCase().contains('COBRANCA');

          // Determina a ação correspondente
          TipoAcaoMR acaoTipo;
          if (rawStatus == 'AGUARDANDO_DESPACHO') {
            acaoTipo = TipoAcaoMR.definirConduta;
          } else if (rawStatus == 'EM_ATENDIMENTO') {
            final bool risco = (triagem?['etiologiaPotencialmenteGrave'] == true) ||
                (triagem?['semiologiaPotencialmenteGrave'] == true);
            acaoTipo = risco ? TipoAcaoMR.riscoRelatado : TipoAcaoMR.finalizar;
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
}