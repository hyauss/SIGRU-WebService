
import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

import 'CampoLeituraMr.dart';

class DadosOcorrenciaMrSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosOcorrenciaMrSection({
        super.key,
        required this.occurrence,
    });

    bool possuiValor(String? valor) {
        final texto = valor?.trim();

        return texto != null &&
            texto.isNotEmpty &&
            texto != '-';
    }

    @override
    Widget build(BuildContext context) {
        final tresS = [
            if (occurrence.forteValenciaSocial)
                'Forte valência social',
            if (occurrence.etiologiaPotencialmenteGrave)
                'Etiologia potencialmente grave',
            if (occurrence.semiologiaPotencialmenteGrave)
                'Semiologia potencialmente grave',
        ].join(', ');

        final campos = <Widget>[
            if (possuiValor(occurrence.nomeSolicitante))
                CampoLeituraMr(
                    label: 'Nome do solicitante',
                    valor: occurrence.nomeSolicitante,
                ),

            if (possuiValor(occurrence.telefoneSolicitante))
                CampoLeituraMr(
                    label: 'Telefone do solicitante',
                    valor: occurrence.telefoneSolicitante,
                ),

            if (possuiValor(occurrence.municipio))
                CampoLeituraMr(
                    label: 'Município',
                    valor: occurrence.municipio,
                ),

            if (possuiValor(occurrence.bairro))
                CampoLeituraMr(
                    label: 'Bairro',
                    valor: occurrence.bairro,
                ),

            if (possuiValor(occurrence.logradouro))
                CampoLeituraMr(
                    label: 'Logradouro',
                    valor: occurrence.logradouro,
                ),

            if (possuiValor(occurrence.numeroEndereco))
                CampoLeituraMr(
                    label: 'Número',
                    valor: occurrence.numeroEndereco,
                ),

            if (possuiValor(occurrence.avenidaProximaConhecida))
                CampoLeituraMr(
                    label: 'Avenida próxima',
                    valor: occurrence.avenidaProximaConhecida,
                ),

            if (possuiValor(occurrence.pontoReferenciaAvenida))
                CampoLeituraMr(
                    label: 'Ponto de referência da avenida',
                    valor: occurrence.pontoReferenciaAvenida,
                ),

            if (possuiValor(occurrence.pontoReferenciaLocal))
                CampoLeituraMr(
                    label: 'Ponto de referência do local',
                    valor: occurrence.pontoReferenciaLocal,
                ),

            if (possuiValor(occurrence.descricaoOcorrencia))
                CampoLeituraMr(
                    label: 'Descrição da ocorrência',
                    valor: occurrence.descricaoOcorrencia,
                ),

            if (possuiValor(tresS))
                CampoLeituraMr(
                    label: '3S detectado?',
                    valor: tresS,
                ),
            
            if (occurrence.quantidadeVitimas != null)
                CampoLeituraMr(
                    label: 'Quantidade de vítimas',
                    valor: occurrence.quantidadeVitimas.toString(),
                ),
        ];

        if (campos.isEmpty) {
            return const SizedBox.shrink();
        }

        return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                const Text(
                    'Dados da ocorrência',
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
