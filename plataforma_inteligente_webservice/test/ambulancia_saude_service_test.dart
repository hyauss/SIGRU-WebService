import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/Services/AmbulanciaSaudeService.dart';

void main() {
  group('AmbulanciaSaudeService Tests', () {
    test('Calcula gradiente de cores corretamente', () {
      final color100 = AmbulanciaSaudeService.getSaudeGradienteColor(100.0);
      final color50 = AmbulanciaSaudeService.getSaudeGradienteColor(50.0);
      final color0 = AmbulanciaSaudeService.getSaudeGradienteColor(0.0);

      expect(color100, const Color(0xFF16A34A)); // Verde
      expect(color50, const Color(0xFFEAB308));  // Amarelo
      expect(color0, const Color(0xFFDC2626));   // Vermelho
    });

    test('Busca temperatura ambiente e prevê saúde com sucesso', () async {
      final service = AmbulanciaSaudeService();
      
      final tempK = await service.getTemperaturaAmbienteKelvin();
      expect(tempK, greaterThan(250.0));
      expect(tempK, lessThan(350.0));

      final dadosAmbulancia = {
        'rpm': 1600,
        'temperaturaLiqArrefecimento': 85,
        'posicaoAcelerador': 30,
        'nivelEmissao': 35,
        'falhas': 'Nenhuma',
      };

      final score = await service.obterPrevisaoSaude(
        dadosAmbulancia: dadosAmbulancia,
        airTempKelvin: tempK,
      );

      expect(score, greaterThanOrEqualTo(0.0));
      expect(score, lessThanOrEqualTo(100.0));
      debugPrint('[TEST] Score de saúde predito: $score%');
    });
  });
}
