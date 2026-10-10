import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

import 'CampoLeituraMr.dart';

class PerguntasEspecificasMrSection extends StatelessWidget {
  final NovaEmergenciaModel occurrence;

  const PerguntasEspecificasMrSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    final respostas = occurrence.perguntasEspecificas?.toMap() ?? {};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Perguntas específicas',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 24),

        if (respostas.isEmpty)
          const Text(
            'Nenhuma pergunta específica registrada.',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
            ),
          )
        else
          Wrap(
            spacing: 40,
            runSpacing: 28,
            children: respostas.entries.map((entry) {
              final valor = entry.value;

              return CampoLeituraMr(
                label: entry.key,
                valor: valor == null
                    ? null
                    : valor is List
                        ? valor.join(', ')
                        : valor.toString(),
              );
            }).toList(),
          ),
      ],
    );
  }
}