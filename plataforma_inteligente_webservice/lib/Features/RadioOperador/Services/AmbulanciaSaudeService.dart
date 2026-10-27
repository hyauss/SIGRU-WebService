import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../DesingSystem/Core/ApiConfig.dart';

class AmbulanciaSaudeService {
  static final AmbulanciaSaudeService instance = AmbulanciaSaudeService._();
  AmbulanciaSaudeService._();

  factory AmbulanciaSaudeService() => instance;

  double? _cachedAirTempKelvin;
  DateTime? _lastWeatherFetchTime;

  /// Busca a temperatura ambiente atual no Estado de SP (Capital) via Open-Meteo.
  /// Retorna o valor convertido para Kelvin (°C + 273.15).
  /// Em conformidade com sistemas críticos de emergência, se não houver conexão
  /// ou medição válida, retorna null (nenhum valor padrão é inventado).
  Future<double?> getTemperaturaAmbienteKelvin() async {
    final now = DateTime.now();
    if (_cachedAirTempKelvin != null &&
        _lastWeatherFetchTime != null &&
        now.difference(_lastWeatherFetchTime!).inMinutes < 10) {
      return _cachedAirTempKelvin;
    }

    try {
      final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=-23.5505&longitude=-46.6333&current=temperature_2m',
      );

      final response = await http.get(url).timeout(const Duration(seconds: 3));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final current = data['current'];
        if (current != null && current['temperature_2m'] != null) {
          final tempC = (current['temperature_2m'] as num).toDouble();
          final tempK = tempC + 273.15;
          _cachedAirTempKelvin = tempK;
          _lastWeatherFetchTime = now;
          return tempK;
        }
      }
    } catch (e) {
      debugPrint('[AmbulanciaSaudeService] Erro ao buscar clima de SP: $e');
    }

    // Em serviço crítico, não assume temperatura arbitrária se não houver medição
    return _cachedAirTempKelvin;
  }

  /// Calcula a previsão de saúde consumindo o modelo de IA (app.py na rota /predict).
  /// Sistema crítico de emergência:
  /// - NÃO assume nenhum valor ausente ou padrão.
  /// - Se qualquer sensor faltar ou a IA estiver indisponível, retorna null ("N/A (Sem dados)").
  Future<double?> obterPrevisaoSaude({
    required Map<String, dynamic> dadosAmbulancia,
    double? airTempKelvin,
    bool hasFalhas = false,
  }) async {
    // 1. Temperatura do ar ambiente (Kelvin)
    final tempAmbienteSensor = _extrairNumero(
      dadosAmbulancia['temperaturaAmbiente'] ??
          dadosAmbulancia['temperaturaArAdmissao'],
    );
    final double? tempAmbiente;
    if (tempAmbienteSensor != null) {
      // Converte para Kelvin se estiver em Celsius
      tempAmbiente = tempAmbienteSensor > 150
          ? tempAmbienteSensor
          : tempAmbienteSensor + 273.15;
    } else {
      tempAmbiente = airTempKelvin ?? await getTemperaturaAmbienteKelvin();
    }

    if (tempAmbiente == null) {
      debugPrint('[AmbulanciaSaudeService] Falha: temperatura ambiente não disponível.');
      return null;
    }

    // 2. RPM (Motor precisa estar em funcionamento e reportar RPM > 0)
    final rpm = _extrairNumero(dadosAmbulancia['rpm']);
    if (rpm == null || rpm <= 0) {
      debugPrint('[AmbulanciaSaudeService] Falha: RPM ausente ou inválido ($rpm).');
      return null;
    }

    // 3. Process temperature (Temperatura real do líquido de arrefecimento ou óleo)
    final tempLiq = _extrairNumero(
      dadosAmbulancia['temperaturaLiqArrefecimento'] ??
          dadosAmbulancia['temperaturaOleo'],
    );
    if (tempLiq == null) {
      debugPrint('[AmbulanciaSaudeService] Falha: temperatura de arrefecimento/óleo ausente.');
      return null;
    }
    final double processTemp = tempLiq > 150 ? tempLiq : tempLiq + 273.15;

    // 4. Posição do acelerador para estimativa de Torque [Nm]
    final load = _extrairNumero(dadosAmbulancia['posicaoAcelerador']);
    if (load == null) {
      debugPrint('[AmbulanciaSaudeService] Falha: posição do acelerador não disponível.');
      return null;
    }
    final torque = 20.0 + (load.clamp(0.0, 100.0) / 100.0) * 40.0;

    // 5. Chamada ao serviço de IA (app.py)
    try {
      final url = Uri.parse('${ApiConfig.aiBaseUrl}/predict');
      final payload = jsonEncode({
        'air_temperature': tempAmbiente,
        'process_temperature': processTemp,
        'rpm': rpm,
        'torque': torque,
      });

      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: payload,
          )
          .timeout(const Duration(seconds: 3));

      if (response.statusCode == 200) {
        final Map<String, dynamic> result = jsonDecode(
          utf8.decode(response.bodyBytes),
        );
        if (result.containsKey('health_score')) {
          final score = (result['health_score'] as num).toDouble();
          return score.clamp(0.0, 100.0);
        }
      } else {
        debugPrint(
          '[AmbulanciaSaudeService] Erro retornado pela IA (${response.statusCode}): ${response.body}',
        );
      }
    } catch (e) {
      debugPrint('[AmbulanciaSaudeService] Falha ao comunicar com IA: $e');
    }

    // Fallback crítico: nenhuma pontuação é fabricada quando a IA falha
    return null;
  }

  /// Retorna a cor calculada dinamicamente por gradiente:
  /// - 100% -> Verde
  /// - 50%  -> Amarelo
  /// - 0%   -> Vermelho
  static Color getSaudeGradienteColor(double score) {
    final clamped = score.clamp(0.0, 100.0);

    if (clamped >= 50.0) {
      // Interpolação de Amarelo (50%) a Verde (100%)
      final t = (clamped - 50.0) / 50.0;
      return Color.lerp(
        const Color(0xFFEAB308), // Amarelo
        const Color(0xFF16A34A), // Verde
        t,
      )!;
    } else {
      // Interpolação de Vermelho (0%) a Amarelo (50%)
      final t = clamped / 50.0;
      return Color.lerp(
        const Color(0xFFDC2626), // Vermelho
        const Color(0xFFEAB308), // Amarelo
        t,
      )!;
    }
  }

  static double? _extrairNumero(dynamic valor) {
    if (valor == null) return null;
    if (valor is num) return valor.toDouble();

    final str = valor.toString();
    final sanitized = str.replaceAll(RegExp(r'[^0-9.-]'), '');
    return double.tryParse(sanitized);
  }
}
