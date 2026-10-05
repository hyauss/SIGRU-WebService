import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaTraumaNaCabeca.dart';

import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT2 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT2({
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
            PerguntaUsouAlcool(
              value: viewModel.obterRespostaEspecifica('usouAlcool'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'usouAlcool',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaTraumaNaCabeca(
              value: viewModel.obterRespostaEspecifica('traumaNaCabeca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'traumaNaCabeca',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaDeformidadeBracoPerna(
              controller: viewModel.deformidadeNosBracosOuPernasController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'deformidadeNosBracosOuPernas',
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
      ],
    );
  }
}