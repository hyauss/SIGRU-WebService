import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

import 'CampoLeituraMr.dart';

class DadosPacienteMrSection extends StatelessWidget {
  final NovaEmergenciaModel occurrence;

  const DadosPacienteMrSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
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

        Wrap(
          spacing: 40,
          runSpacing: 28,
          children: [
            CampoLeituraMr(
              label: 'Como está a fala?',
              valor: occurrence.falaDoPaciente,
            ),
            CampoLeituraMr(
              label: 'Consegue falar?',
              valor: occurrence.consegueFalar,
            ),
            CampoLeituraMr(
              label: 'Mexe os braços?',
              valor: occurrence.mexeOsBracos,
            ),
            CampoLeituraMr(
              label: 'Mexe as pernas?',
              valor: occurrence.mexeAsPernas,
            ),
            CampoLeituraMr(
              label: 'Está sangrando?',
              valor: occurrence.estaSangrando,
            ),
            CampoLeituraMr(
              label: 'Quanto e onde?',
              valor: occurrence.quantoOndeSangrando,
            ),
            CampoLeituraMr(
              label: 'Respiração',
              valor: occurrence.respiracaoPaciente,
            ),
            CampoLeituraMr(
              label: 'Falta de ar?',
              valor: occurrence.estaComFaltaDeAr,
            ),
            CampoLeituraMr(
              label: 'Cor da pele normal?',
              valor: occurrence.corPeleNormal,
            ),
            CampoLeituraMr(
              label: 'Pele quente ou fria?',
              valor: occurrence.peleQuenteOuFria,
            ),
            CampoLeituraMr(
              label: 'Queixas adicionais',
              valor: occurrence.queixasAdicionais,
              largura: 560,
            ),
          ],
        ),
      ],
    );
  }
}