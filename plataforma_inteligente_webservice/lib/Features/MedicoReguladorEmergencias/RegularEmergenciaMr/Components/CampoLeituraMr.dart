
import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/AtualizacaoOcorrenciaModel.dart';

class CampoLeituraMr extends StatelessWidget {
  final String label;
  final String? valor;
  final double largura;
  final List<AtualizacaoCampoMr> atualizacoes;

  const CampoLeituraMr({
    super.key,
    required this.label,
    this.valor,
    this.largura = 260,
    this.atualizacoes = const [],
  });

  String formatarHora(DateTime? dataHora) {
    if (dataHora == null) return '';

    final hora = dataHora.hour.toString().padLeft(2, '0');
    final minuto = dataHora.minute.toString().padLeft(2, '0');

    return '$hora:$minuto';
  }

  @override
  Widget build(BuildContext context) {
    final texto = valor?.trim();

    final possuiValor =
        texto != null && texto.isNotEmpty && texto != '-';

    final possuiAtualizacoes = atualizacoes.isNotEmpty;

    // Não exibe campos sem valor e sem atualizações.
    if (!possuiValor && !possuiAtualizacoes) {
      return const SizedBox.shrink();
    }

    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            // Título do campo
            Text(
                label,
                style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF000000),
                ),
            ),

            const SizedBox(height: 8),

            // Valor original informado pelo TARM
            Text(
                possuiValor ? texto : '-',
                style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF000000),
                ),
            ),

            // Histórico de atualizações
            for (final atualizacao in atualizacoes) ...[
                const SizedBox(height: 6),

                Text(
                    atualizacao.dataHora != null
                        ? 'Atualização do ${atualizacao.origem} às ${formatarHora(atualizacao.dataHora)}:'
                        : 'Atualização do ${atualizacao.origem}:',
                    style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF666666),
                    ),
                ),

                const SizedBox(height: 2),

                Text(
                    atualizacao.valor,
                    style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF000000),
                    ),
                ),
            ],
        ],

    );
  }
}
