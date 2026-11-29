import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaFazAlgumTratamento.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaTentouOuFalandoSeMatar.dart';
import '../Components/PerguntaEstaAgressivo.dart';
import '../Components/PerguntaEstaAgitadoInquieto.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC4 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC4({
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
            PerguntaTentouOuFalandoSeMatar(
              controller: viewModel.tentouOuFalandoSeMatarController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'tentouOuFalandoSeMatar',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEstaAgressivo(
              value: viewModel.obterRespostaEspecifica('estaAgressivo'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaAgressivo',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEstaAgitadoInquieto(
              value: viewModel.obterRespostaEspecifica('agitadoOuInquieto'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'agitadoOuInquieto',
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