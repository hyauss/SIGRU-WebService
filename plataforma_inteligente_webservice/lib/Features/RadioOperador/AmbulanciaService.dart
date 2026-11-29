import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../DesingSystem/Core/ApiConfig.dart';
import '../../DesingSystem/Core/SecureStorage.dart';
import 'PainelPrincipal/Models/PainelResourceModel.dart';
import 'Services/AmbulanciaSaudeService.dart';

class AmbulanciaService {
  final AmbulanciaSaudeService _saudeService;

  AmbulanciaService({AmbulanciaSaudeService? saudeService})
      : _saudeService = saudeService ?? AmbulanciaSaudeService();

  Future<List<PainelResourceModel>> buscarAmbulancias() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/ambulance');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        
        // Obtém a temperatura do ar de SP uma única vez para o lote de ambulâncias
        final airTempKelvin = await _saudeService.getTemperaturaAmbienteKelvin();

        return await Future.wait(
          list.map(
            (item) => _mapToPainelResource(
              Map<String, dynamic>.from(item),
              airTempKelvin: airTempKelvin,
            ),
          ),
        );
      } else {
        throw Exception(
          'Erro ao buscar ambulâncias: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha ao comunicar com o serviço de ambulâncias: $e');
    }
  }

  Future<PainelResourceModel> _mapToPainelResource(
    Map<String, dynamic> item, {
    double? airTempKelvin,
  }) async {
    final placa = (item['placa'] ?? '').toString();
    final nome = placa.isNotEmpty ? 'AMB-$placa' : (item['id'] ?? 'Ambulância').toString();
    final occurrenceId = (item['occurrenceId'] ?? '').toString().trim();
    final bool hasOccurrence = occurrenceId.isNotEmpty && occurrenceId != 'null';
    final rawStatus = (item['status'] ?? 'Available').toString();

    final String status;

    if (hasOccurrence && rawStatus.toLowerCase() == 'available') {
      status = 'Aguardando confirmação da ambulância';
    } else {
      status = switch (rawStatus.toLowerCase()) {
        'available' => 'Disponível',
        'notavailable' => 'Indisponível',
        'inroute' => 'Em deslocamento até emergência',
        'triage' => 'Realizando triagem',
        'awaitingmedicalreguladtor' => 'Aguardando instruções do MR',
        'localtreatment' => 'Realizando tratamento no local',
        'inhospitalroute' => 'Em deslocamento até o hospital',
        'awaitinhospitalbed' => 'Aguardando vaga no hospital',
        'casehandover' => 'Realizando passagem do caso',
        'awaitingradiooperator' => 'Aguardando liberação do RO',
        'replenishingmaterials' => 'Reabastecendo materiais',
        _ => rawStatus.isNotEmpty ? rawStatus : 'Indisponível',
      };
    }

    final rawTipo = (item['tipo'] ?? '').toString();
    final tipo = _formatarTipoAmbulancia(rawTipo);

    final falhas = (item['falhas'] ?? 'Nenhuma').toString();
    final bool hasFalhas = falhas.isNotEmpty &&
        falhas.toLowerCase() != 'nenhuma' &&
        !falhas.contains('Falhas detectadas: ') &&
        falhas != 'Falhas detectadas:';

    // Calcula a porcentagem de saúde consumindo o modelo de IA (app.py)
    // Se faltar dados ou a IA não responder, define estritamente como "N/A (Sem dados)"
    final saudePercentual = await _saudeService.obterPrevisaoSaude(
      dadosAmbulancia: item,
      airTempKelvin: airTempKelvin,
      hasFalhas: hasFalhas,
    );
    final estadoSaude = saudePercentual != null
        ? '${saudePercentual.toStringAsFixed(1)}%'
        : 'N/A (Sem dados)';

    final lat = item['latitude']?.toString();
    final long = item['longitude']?.toString();
    final localizacao = (lat != null && long != null && lat != '0.0' && lat != '0' && lat != '—')
        ? 'Base ($lat, $long)'
        : 'Base Operacional';

    return PainelResourceModel(
      nome: nome,
      status: status,
      localizacao: localizacao,
      tipo: tipo,
      estadoSaude: estadoSaude,
      distanciaAproximada: '—',
      falhas: falhas,
      testes: (item['indicadorTestes'] ?? 'Aprovados').toString(),
      emissao: (item['nivelEmissao'] ?? 'Normal').toString(),
      airbag: (item['airbag'] ?? 'Ativo').toString(),
      estabilidade: (item['controleEstabilidade'] ?? 'Normal').toString(),
      bateria: item['tensaoBateria'] != null ? '${item['tensaoBateria']} V' : '—',
      temperaturaArrefecimento: item['temperaturaLiqArrefecimento'] != null
          ? '${item['temperaturaLiqArrefecimento']} °C'
          : '—',
      temperaturaOleo: item['temperaturaOleo'] != null
          ? '${item['temperaturaOleo']} °C'
          : '—',
      combustivel: item['nivelDeCombustivel'] != null
          ? '${item['nivelDeCombustivel']}%'
          : '—',
      pressaoCombustivel: item['pressaoCombustivel'] != null
          ? '${item['pressaoCombustivel']} bar'
          : '—',
      rpm: item['rpm'] != null ? '${item['rpm']} rpm' : '—',
      velocidade: item['velocidade'] != null ? '${item['velocidade']} km/h' : '—',
      fluxoArEntrada: item['fluxoDeArEntrada'] != null ? '${item['fluxoDeArEntrada']} g/s' : '—',
      acelerador: item['posicaoAcelerador'] != null ? '${item['posicaoAcelerador']}%' : '—',
      pressaoColetor: item['pressaoColetorAdmissao'] != null
          ? '${item['pressaoColetorAdmissao']} kPa'
          : '—',
      vin: (item['numeroIdentificacao'] ?? '—').toString(),
      placa: placa.isNotEmpty ? placa : '—',
      latitude: lat ?? '—',
      longitude: long ?? '—',
    );
  }

  String _formatarTipoAmbulancia(String tipo) {
    switch (tipo.trim().toUpperCase()) {
      case 'UNIDADE_SUPORTE_AVANCADO':
        return 'USA';

      case 'UNIDADE_SUPORTE_BASICO':
        return 'USB';

      case 'EQUIPE_AEROMEDICO':
        return 'AERO';

      case 'EQUIPE_EMBARCACAO':
        return 'EMBARC';

      case 'MOTOLANCIA':
        return 'MOTO';

      case 'VEICULO_INTERVENCAO_RAPIDA':
        return 'VIR';

      default:
        return tipo.isEmpty ? '—' : tipo;
    }
  }
}