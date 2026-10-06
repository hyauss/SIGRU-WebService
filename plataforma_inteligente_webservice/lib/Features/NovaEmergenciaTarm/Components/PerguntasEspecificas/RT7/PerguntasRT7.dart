import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaQueimaduraOnde.dart';
import '../Components/PerguntaFormouBolhas.dart';

import '../Components/PerguntaFoiQueimadoPeloQue.dart';
import '../Components/PerguntaHouveQueda.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaEstavaAmbienteFechadoInalouFumaca.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT7 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT7({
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
            PerguntaQueimaduraOnde(
              controller: viewModel.queimaduraOndeController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'queimaduraOnde',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaFormouBolhas(
              controller: viewModel.formouBolhasController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'formouBolhas',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaFoiQueimadoPeloQue(
              controller: viewModel.foiQueimadoPeloQueController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'foiQueimadoPeloQue',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaHouveQueda(
              controller: viewModel.houveQuedaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'houveQueda',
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
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstavaAmbienteFechadoInalouFumaca(
              controller: viewModel.estavaEmAmbienteFechadoOuInalouFumacaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estavaEmAmbienteFechadoOuInalouFumaca',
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