import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';

import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/CampoLeituraMr.dart';

class DadosPacienteSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosPacienteSection({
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
                    label: 'Como está a fala do paciente?',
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
                    label: 'Quanto e onde está sangrando?',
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
                    label: 'Como está a respiração do paciente?',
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
                    label: 'Está com falta de ar?',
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

        return EmergencySection(
            title: 'Dados do paciente',
            children: campos,
        );
    }
}