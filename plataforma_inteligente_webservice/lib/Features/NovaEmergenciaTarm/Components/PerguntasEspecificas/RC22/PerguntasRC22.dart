import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaTemDorToracica.dart';
import '../Components/PerguntaTemAlgumaDoencaCoracao.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaTeveAbaloEmocional.dart';

import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaEstaQuantoTempoSemAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaEstaQuantoTempoSemDrogas.dart';

class PerguntasRC22 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC22({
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
            PerguntaTemDorToracica(
              controller: viewModel.dorToracicaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'dorToracica',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaTemAlgumaDoencaCoracao(
              controller: viewModel.doencaNoCoracaoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'doencaNoCoracao',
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
            PerguntaTeveAbaloEmocional(
              value: viewModel.obterRespostaEspecifica('teveAbaloEmocional'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'teveAbaloEmocional',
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
              value: viewModel.obterRespostaEspecifica('usouAlcool',),
              onChanged: viewModel.alterarUsouAlcool,
            ),
            if (viewModel.mostrarQuantoTempoSemAlcool) ...[
              const SizedBox(width: columnGap),
              PerguntaEstaQuantoTempoSemAlcool(
                controller: viewModel.quantoTempoSemAlcoolController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'quantoTempoSemAlcool',
                    valor,
                  );
                },
              ),
            ],
            const SizedBox(width: columnGap),
            PerguntaUsouDrogas(
              value: viewModel.obterRespostaEspecifica('usouDrogas',),
              onChanged: viewModel.alterarUsouDrogas,
            ),
            if (viewModel.mostrarQuantoTempoSemDrogas) ...[
              const SizedBox(width: columnGap),
              PerguntaEstaQuantoTempoSemDrogas(
                controller: viewModel.quantoTempoSemDrogasController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'quantoTempoSemDrogas',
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