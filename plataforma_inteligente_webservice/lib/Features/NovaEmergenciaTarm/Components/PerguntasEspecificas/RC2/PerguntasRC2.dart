import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaAlergicoAQue.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaComoEstaLinguaERosto.dart';
import '../Components/PerguntaBarulhoRespirar.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';

class PerguntasRC2 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC2({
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
            PerguntaAlergicoAQue(
              controller: viewModel.alergicoAQueController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'alergicoAQue',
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
            PerguntaBarulhoRespirar(
              value: viewModel.obterRespostaEspecifica('barulhoAoRespirar'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'barulhoAoRespirar',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaComoEstaLinguaERosto(
              controller: viewModel.comoEstaLinguaERostoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoEstaLinguaERosto',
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