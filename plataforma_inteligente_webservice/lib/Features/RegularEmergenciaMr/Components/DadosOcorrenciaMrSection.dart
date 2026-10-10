import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

import 'CampoLeituraMr.dart';

class DadosOcorrenciaMrSection extends StatelessWidget {
  final NovaEmergenciaModel occurrence;

  const DadosOcorrenciaMrSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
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

        Wrap(
          spacing: 40,
          runSpacing: 28,
          children: [
            CampoLeituraMr(
              label: 'Nome do solicitante',
              valor: occurrence.nomeSolicitante,
            ),
            CampoLeituraMr(
              label: 'Telefone do solicitante',
              valor: occurrence.telefoneSolicitante,
            ),
            CampoLeituraMr(
              label: 'Município',
              valor: occurrence.municipio,
            ),
            CampoLeituraMr(
              label: 'Bairro',
              valor: occurrence.bairro,
            ),
            CampoLeituraMr(
              label: 'Logradouro',
              valor: occurrence.logradouro,
            ),
            CampoLeituraMr(
              label: 'Número',
              valor: occurrence.numeroEndereco,
            ),
            CampoLeituraMr(
              label: 'Avenida próxima',
              valor: occurrence.avenidaProximaConhecida,
            ),
            CampoLeituraMr(
              label: 'Ponto de referência da avenida',
              valor: occurrence.pontoReferenciaAvenida,
            ),
            CampoLeituraMr(
              label: 'Ponto de referência do local',
              valor: occurrence.pontoReferenciaLocal,
            ),
            CampoLeituraMr(
              label: 'Descrição da ocorrência',
              valor: occurrence.descricaoOcorrencia,
              largura: 560,
            ),
            CampoLeituraMr(
                label: '3S detectado?',
                valor: [
                    if (occurrence.forteValenciaSocial)
                    'Forte valência social',
                    if (occurrence.etiologiaPotencialmenteGrave)
                    'Etiologia potencialmente grave',
                    if (occurrence.semiologiaPotencialmenteGrave)
                    'Semiologia potencialmente grave',
                ].join(', '),
            ),
          ],
        ),
      ],
    );
  }
}