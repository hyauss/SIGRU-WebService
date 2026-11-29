import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Components/PerguntasEspecificas/PerguntasEspecificasLabels.dart';

import 'CampoLeituraMr.dart';

class PerguntasEspecificasMrSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const PerguntasEspecificasMrSection({
        super.key,
        required this.occurrence,
    });

    String? formatarValor(dynamic valor) {
        if (valor == null) {
            return null;
        }

        if (valor is bool) {
            return valor ? 'Sim' : 'Não';
        }

        final texto = valor is List
            ? valor.join(', ').trim()
            : valor.toString().trim();

        if (texto.isEmpty || texto == '-') {
            return null;
        }

        switch (texto.toLowerCase()) {
            case 'true':
            case 'sim':
                return 'Sim';
            case 'false':
            case 'nao':
            case 'não':
                return 'Não';
            case 'naosei':
                return 'Não sei';
            case 'temsinais':
                return 'Tem sinais';
            default:
                return texto;
        }
    }

    @override
    Widget build(BuildContext context) {
        final respostas = occurrence.perguntasEspecificas?.toMap() ?? {};

        final campos = <Widget>[];

        for (final entry in respostas.entries) {
            final valor = formatarValor(entry.value);

            if (valor == null) {
                continue;
            }

            campos.add(
                CampoLeituraMr(
                    label: perguntasEspecificasLabels[entry.key] ?? entry.key,
                    valor: valor,
                ),
            );
        }

        if (campos.isEmpty) {
            return const SizedBox.shrink();
        }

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

                ...List.generate(
                    (campos.length / 5).ceil(),
                    (linha) {
                        final inicio = linha * 5;
                        final fim = (inicio + 5 > campos.length)
                            ? campos.length
                            : inicio + 5;

                        final camposDaLinha = campos.sublist(inicio, fim);

                        return Padding(
                            padding: const EdgeInsets.only(bottom: 28),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    for (int i = 0; i < 5; i++) ...[
                                        if (i > 0)
                                            const SizedBox(width: 40),

                                        Expanded(
                                            child: i < camposDaLinha.length
                                                ? camposDaLinha[i]
                                                : const SizedBox.shrink(),
                                        ),
                                    ],
                                ],
                            ),
                        );
                    },
                ),
            ],
        );
    }
}