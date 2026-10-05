import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaRostoInchado.dart';
import '../Components/PerguntaLinguaInchada.dart';
import '../Components/PerguntaDorCoceira.dart';

class PerguntasRC21 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC21({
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
            PerguntaPerdeuSentidos(
              controller: viewModel.perdeuOsSentidosController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'perdeuOsSentidos',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaRostoInchado(
              value: viewModel.obterRespostaEspecifica('rostoEstaInchado'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'rostoEstaInchado',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaLinguaInchada(
              value: viewModel.obterRespostaEspecifica('linguaEstaInchada'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'linguaEstaInchada',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            // TODO: FAZER MANIPULAÇÃO DESSE DADO
            PerguntaDorCoceira(
              values: [
                viewModel.obterRespostaEspecifica('coceira') ?? false,
                viewModel.obterRespostaEspecifica('dor') ?? false,
              ],
              onChanged: (index) {
                viewModel.alterarDorCoceira(index);
              },
            ),
          ],
        ),
      ],
    );
  }
}