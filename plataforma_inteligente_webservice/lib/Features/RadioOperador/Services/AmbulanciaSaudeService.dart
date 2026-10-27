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
  /// Possui cache de 10 minutos e fallback seguro de 25°C (298.15 K).
  Future<double> getTemperaturaAmbienteKelvin() async {
    final now = DateTime.now();
    if (_cachedAirTempKelvin != null &&
        _lastWeatherFetchTime != null &&
        now.difference(_lastWeatherFetchTime!).inMinutes < 10) {
      return _cachedAirTempKelvin!;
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

    // Fallback: 25 °C = 298.15 K
    return _cachedAirTempKelvin ?? 298.15;
  }

  /// Calcula a previsão de saúde consumindo o modelo de IA (app.py na rota /predict).
  /// Caso a IA não responda ou retorne erro, faz fallback baseado nas falhas do OBD-II.
  Future<double> obterPrevisaoSaude({
    required Map<String, dynamic> dadosAmbulancia,
    double? airTempKelvin,
    bool hasFalhas = false,
  }) async {
    final tempAmbiente = airTempKelvin ?? await getTemperaturaAmbienteKelvin();

    // 1. RPM
    final rpmRaw = _extrairNumero(dadosAmbulancia['rpm']);
    final rpm = (rpmRaw != null && rpmRaw > 0) ? rpmRaw : 1500.0;

    // 2. Process temperature (Temperatura de arrefecimento ou óleo em Kelvin)
    final tempLiq = _extrairNumero(
      dadosAmbulancia['temperaturaLiqArrefecimento'] ??
          dadosAmbulancia['temperaturaOleo'],
    );
    final double processTemp;
    if (tempLiq != null && tempLiq > 0) {
      // Se veio em Celsius do OBD-II (ex: 85°C)
      processTemp = tempLiq + 273.15;
    } else {
      // Padrão do modelo AI4I (cerca de 10K acima da temperatura ambiente)
      processTemp = tempAmbiente + 10.0;
    }

    // 3. Torque estimado com base na carga do motor / posição do acelerador
    final load = _extrairNumero(
          dadosAmbulancia['posicaoAcelerador'] ??
              dadosAmbulancia['nivelEmissao'],
        ) ??
        35.0;
    // O torque médio no modelo AI4I varia de ~20 a 60 Nm
    final torque = 20.0 + (load.clamp(0.0, 100.0) / 100.0) * 40.0;

    // 4. Chamada ao serviço de IA (app.py)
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

    // Fallback caso a IA esteja indisponível:
    // Se houver falhas detectadas no OBD-II: 45.0%, caso contrário: 98.0%
    return hasFalhas ? 45.0 : 98.0;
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
