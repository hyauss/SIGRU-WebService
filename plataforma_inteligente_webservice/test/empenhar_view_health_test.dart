import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/Empenhar/EmpenharView.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/PainelPrincipal/Models/PainelEmergencyModel.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/PainelPrincipal/Models/PainelResourceModel.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/Services/AmbulanciaSaudeService.dart';

void main() {
  testWidgets('EmpenharView exibe % de saúde com gradiente de cor', (
    WidgetTester tester,
  ) async {
    const emergency = PainelEmergencyModel(
      numero: 'EME-001',
      gravidade: 'Alta',
      apelido: 'Clínica',
      municipio: 'São Paulo',
      bairro: 'Bela Vista',
      recurso: 'USA',
    );

    const resources = [
      PainelResourceModel(
        nome: 'AMB-ABC1234',
        status: 'Disponível',
        localizacao: 'Base SP',
        tipo: 'USA',
        estadoSaude: '95.0%',
      ),
      PainelResourceModel(
        nome: 'AMB-XYZ9876',
        status: 'Disponível',
        localizacao: 'Base SP',
        tipo: 'USB',
        estadoSaude: '40.0%',
      ),
    ];

    await tester.pumpWidget(
      const MaterialApp(
        home: EmpenharView(emergency: emergency, resources: resources),
      ),
    );

    // Verifica que as porcentagens de saúde são exibidas na tabela
    final text95 = find.text('95.0%');
    final text40 = find.text('40.0%');

    expect(text95, findsOneWidget);
    expect(text40, findsOneWidget);

    final Text widget95 = tester.widget(text95);
    final Text widget40 = tester.widget(text40);

    expect(widget95.style?.color, AmbulanciaSaudeService.getSaudeGradienteColor(95.0));
    expect(widget40.style?.color, AmbulanciaSaudeService.getSaudeGradienteColor(40.0));
    expect(widget95.style?.fontWeight, FontWeight.w600);
  });
}
