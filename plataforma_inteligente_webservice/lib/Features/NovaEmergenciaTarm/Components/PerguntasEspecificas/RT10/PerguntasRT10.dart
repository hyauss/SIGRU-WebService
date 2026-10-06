import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaDeformidadeTorax.dart';

import '../Components/PerguntaTemViscerasAparecendo.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaConvulsionou.dart';

class PerguntasRT10 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT10({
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
            PerguntaQuandoFoiEpisodio(
              controller: viewModel.quandoFoiOEpisodioController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoFoiOEpisodio',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaDeformidadeTorax(
              controller: viewModel.deformidadeNoToraxController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'deformidadeNoTorax',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemViscerasAparecendo(
              controller: viewModel.temViscerasAparecendoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'temViscerasAparecendo',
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
            PerguntaConvulsionou(
              value: viewModel.obterRespostaEspecifica('convulsionou'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'convulsionou',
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