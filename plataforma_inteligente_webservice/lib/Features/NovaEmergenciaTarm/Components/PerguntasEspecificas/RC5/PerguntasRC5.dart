import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaTraumaNaCabeca.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC5 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;
  
  const PerguntasRC5({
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
            PerguntaFazAlgumTratamento(
              controller: viewModel.fazAlgumTratamentoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'fazAlgumTratamento',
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
            PerguntaUsouDrogas(
              value: viewModel.obterRespostaEspecifica('usouDrogas'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'usouDrogas',
                  valor,
                );
              },
            ),
          ],
        ),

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