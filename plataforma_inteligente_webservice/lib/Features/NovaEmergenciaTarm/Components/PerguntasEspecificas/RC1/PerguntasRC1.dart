import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaBocaTorta.dart';
import '../Components/PerguntaLadoCorpoDormente.dart';
import '../Components/PerguntaJaTeveAvc.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';

class PerguntasRC1 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC1({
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
            PerguntaConvulsionou(
              value: viewModel.obterRespostaEspecifica('convulsionou'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'convulsionou',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaBocaTorta(
              value: viewModel.obterRespostaEspecifica('bocaTorta'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'bocaTorta',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaLadoCorpoDormente(
              controller: viewModel.ladoCorpoDormenteController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'ladoCorpoDormente',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaJaTeveAvc(
              controller: viewModel.jaTeveAvcController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'jaTeveAvc',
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
      ],
    );
  }
}