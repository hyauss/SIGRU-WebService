import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaComoOcorreu.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaBarulhoRespirar.dart';

import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC8 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC8({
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
            PerguntaComoOcorreu(
              controller: viewModel.comoOcorreuController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoOcorreu',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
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
      ],
    );
  }
}