import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaEstaEmViaPublica.dart';
import '../Components/PerguntaEstavaDeCapaceteCinto.dart';

import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaSangramentoOuvido.dart';
import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaSangramentoNariz.dart';

import '../Components/PerguntaComoEstaoBracosEPernas.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT9 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT9({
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
            PerguntaSangramentoOuvido(
              value: viewModel.obterRespostaEspecifica('sangramentoNoOuvido'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'sangramentoNoOuvido',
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
            PerguntaSangramentoNariz(
              value: viewModel.obterRespostaEspecifica('sangramentoNoNariz'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'sangramentoNoNariz',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaComoEstaoBracosEPernas(
              controller: viewModel.comoEstaoBracosEPernasController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoEstaoBracosEPernas',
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