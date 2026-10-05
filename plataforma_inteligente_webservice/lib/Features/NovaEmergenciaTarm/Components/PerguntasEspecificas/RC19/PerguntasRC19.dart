import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaTemCostumeBeber.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';

import '../Components/PerguntaEstaQuantoTempoSemAlcool.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaBateuACabeca.dart';

import '../Components/PerguntaTemDoencaMental.dart';
import '../Components/PerguntaQualDoenca.dart';

class PerguntasRC19 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC19({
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
            PerguntaTemCostumeBeber(
              controller: viewModel.temCostumeDeBeberController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'temCostumeDeBeber',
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
            PerguntaEstaQuantoTempoSemAlcool(
              controller: viewModel.quantoTempoSemAlcoolController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantoTempoSemAlcool',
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
            PerguntaBateuACabeca(
              value: viewModel.obterRespostaEspecifica('bateuACabeca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'bateuACabeca',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemDoencaMental(
              value: viewModel.obterRespostaEspecifica('temDoencaMental',),
              onChanged: viewModel.alterarTemDoencaMental,
            ),
            if (viewModel.mostrarQualDoenca) ...[
              const SizedBox(width: columnGap),
              PerguntaQualDoenca(
                controller: viewModel.qualDoencaController,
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