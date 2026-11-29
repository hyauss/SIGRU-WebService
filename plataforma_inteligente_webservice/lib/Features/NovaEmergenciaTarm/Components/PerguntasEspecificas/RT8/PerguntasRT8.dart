import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaEstaEmViaPublica.dart';
import '../Components/PerguntaEstavaDeCapaceteCinto.dart';

import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaBateuACabeca.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT8 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;
  
  const PerguntasRT8({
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
            PerguntaEstaEmViaPublica(
              controller: viewModel.estaEmViaPublicaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaEmViaPublica',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEstavaDeCapaceteCinto(
              controller: viewModel.estavaDeCapaceteOuCintoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estavaDeCapaceteOuCinto',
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
            PerguntaBateuACabeca(
              value: viewModel.obterRespostaEspecifica('bateuACabeca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'bateuACabeca',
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