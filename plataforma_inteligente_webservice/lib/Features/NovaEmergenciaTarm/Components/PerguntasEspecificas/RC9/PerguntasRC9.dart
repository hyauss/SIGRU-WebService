import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaAgressivoComOutros.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaAgressivoComSi.dart';

import '../Components/PerguntaTentouOuFalandoSeMatar.dart';
import '../Components/PerguntaEstaAgitadoInquieto.dart';
import '../Components/PerguntaEstaAlimentado.dart';

import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaTemDoencaMental.dart';
import '../Components/PerguntaQualDoenca.dart';

class PerguntasRC9 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC9({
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
            PerguntaAgressivoComOutros(
              value: viewModel.obterRespostaEspecifica('agressivoComOutros'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'agressivoComOutros',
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
            PerguntaOrientadoConfuso(
              value: viewModel.obterRespostaEspecifica('orientadoOuConfuso'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'orientadoOuConfuso',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaAgressivoComSi(
              value: viewModel.obterRespostaEspecifica('agressivoComSi'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'agressivoComSi',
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
            PerguntaEstaAgitadoInquieto(
              value: viewModel.obterRespostaEspecifica('agitadoOuInquieto'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'agitadoOuInquieto',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEstaAlimentado(
              value: viewModel.obterRespostaEspecifica('estaSeAlimentando'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaSeAlimentando',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            const SizedBox(width: columnGap),
            PerguntaTemDoencaMental(
              value: viewModel.obterRespostaEspecifica('temDoencaMental'),
              onChanged: viewModel.alterarTemDoencaMental,
            ),
            if (viewModel.mostrarQualDoencaRC9) ...[
              const SizedBox(width: columnGap),
              PerguntaQualDoenca(
                controller: viewModel.quantoTempoFazController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'qualDoenca',
                    valor,
                  );
                },
              ),
            ],
          ],
        ),
      ],
    );
  }
}