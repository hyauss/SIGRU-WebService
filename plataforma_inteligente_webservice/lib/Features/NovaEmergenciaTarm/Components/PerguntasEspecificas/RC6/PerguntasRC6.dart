import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaJaTeveADorAntes.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaSentindoMaisAlgumaCoisa.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';
import '../Components/PerguntaHouveTrauma.dart';

class PerguntasRC6 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC6({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    const columnGap = 40.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaQuantoTempoFaz(
              controller: viewModel.quantoTempoFazController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantoTempoFaz',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaJaTeveADorAntes(
              controller: viewModel.jaTeveADorAntesController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'jaTeveADorAntes',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaTeveAlgumDesmaio(
              controller: viewModel.teveAlgumDesmaioController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'teveAlgumDesmaio',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(
              value: viewModel.obterRespostaEspecifica('orientadoOuConfuso'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'orientadoOuConfuso',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaSentindoMaisAlgumaCoisa(
              controller: viewModel.sentindoMaisAlgumaCoisaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'sentindoMaisAlgumaCoisa',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaFazAlgumTratamento(
              controller: viewModel.fazAlgumTratamentoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'fazAlgumTratamento',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaHouveTrauma(
              controller: viewModel.houveTraumaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'houveTrauma',
                  valor,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}