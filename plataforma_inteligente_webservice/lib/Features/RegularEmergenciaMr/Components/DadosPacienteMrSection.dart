
import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

import 'CampoLeituraMr.dart';

class DadosPacienteMrSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosPacienteMrSection({
        super.key,
        required this.occurrence,
    });

    bool deveExibirCampo(String? valor, String nomeCampo) {
        final texto = valor?.trim();

        final possuiValor =
            texto != null && texto.isNotEmpty && texto != '-';

        final possuiAtualizacoes =
            occurrence.atualizacoesDoCampo(nomeCampo).isNotEmpty;

        return possuiValor || possuiAtualizacoes;
    }

    @override
    Widget build(BuildContext context) {
        final campos = <Widget>[
            if (deveExibirCampo(
                occurrence.falaDoPaciente,
                'triagemTarm.falaDoPaciente',
            ))
                CampoLeituraMr(
                    label: 'Como está a fala?',
                    valor: occurrence.falaDoPaciente,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.falaDoPaciente',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.consegueFalar,
                'triagemTarm.consegueFalar',
            ))
                CampoLeituraMr(
                    label: 'Consegue falar?',
                    valor: occurrence.consegueFalar,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.consegueFalar',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.mexeOsBracos,
                'triagemTarm.mexeOsBracos',
            ))
                CampoLeituraMr(
                    label: 'Mexe os braços?',
                    valor: occurrence.mexeOsBracos,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.mexeOsBracos',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.mexeAsPernas,
                'triagemTarm.mexeAsPernas',
            ))
                CampoLeituraMr(
                    label: 'Mexe as pernas?',
                    valor: occurrence.mexeAsPernas,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.mexeAsPernas',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.estaSangrando,
                'triagemTarm.estaSangrando',
            ))
                CampoLeituraMr(
                    label: 'Está sangrando?',
                    valor: occurrence.estaSangrando,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.estaSangrando',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.quantoOndeSangrando,
                'triagemTarm.quantoOndeSangrando',
            ))
                CampoLeituraMr(
                    label: 'Quanto e onde?',
                    valor: occurrence.quantoOndeSangrando,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.quantoOndeSangrando',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.respiracaoPaciente,
                'triagemTarm.respiracaoPaciente',
            ))
                CampoLeituraMr(
                    label: 'Respiração',
                    valor: occurrence.respiracaoPaciente,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.respiracaoPaciente',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.estaComFaltaDeAr,
                'triagemTarm.estaComFaltaDeAr',
            ))
                CampoLeituraMr(
                    label: 'Falta de ar?',
                    valor: occurrence.estaComFaltaDeAr,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.estaComFaltaDeAr',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.corPeleNormal,
                'triagemTarm.corPeleNormal',
            ))
                CampoLeituraMr(
                    label: 'Cor da pele normal?',
                    valor: occurrence.corPeleNormal,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.corPeleNormal',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.peleQuenteOuFria,
                'triagemTarm.peleQuenteOuFria',
            ))
                CampoLeituraMr(
                    label: 'Pele quente ou fria?',
                    valor: occurrence.peleQuenteOuFria,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.peleQuenteOuFria',
                    ),
                ),

            if (deveExibirCampo(
                occurrence.queixasAdicionais,
                'triagemTarm.queixasAdicionais',
            ))
                CampoLeituraMr(
                    label: 'Queixas adicionais',
                    valor: occurrence.queixasAdicionais,
                    atualizacoes: occurrence.atualizacoesDoCampo(
                        'triagemTarm.queixasAdicionais',
                    ),
                ),
        ];

        if (campos.isEmpty) {
            return const SizedBox.shrink();
        }

        return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                const Text(
                    'Dados do paciente',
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
