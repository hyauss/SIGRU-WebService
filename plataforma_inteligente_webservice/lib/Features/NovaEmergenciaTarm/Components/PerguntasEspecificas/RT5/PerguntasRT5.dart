import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQualSubstanciaQuantidade.dart';
import '../Components/PerguntaHaQuantoTempoIngeriu.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaConvulsionou.dart';

import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaTemDoencaMental.dart';
import '../Components/PerguntaQualDoenca.dart';

class PerguntasRT5 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT5({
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
            PerguntaQualSubstanciaQuantidade(
              controller: viewModel.qualSubstanciaEQuantidadeController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'qualSubstanciaEQuantidade',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaHaQuantoTempoIngeriu(
              controller: viewModel.haQuantoTempoIngeriuController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'haQuantoTempoIngeriu',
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

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaOrientadoConfuso(),
            const SizedBox(width: columnGap),
            PerguntaTemDoencaMental(
              value: viewModel.obterRespostaEspecifica('temDoencaMental'),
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