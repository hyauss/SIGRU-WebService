import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaHouveTrauma.dart';
import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaFezesVomitoComSangue.dart';

import '../Components/PerguntaEstaGestante.dart';
import '../Components/PerguntaQualTempoGravidez.dart';

class PerguntasRC13 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC13({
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
            PerguntaHouveTrauma(
              controller: viewModel.houveTraumaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'houveTrauma',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQuandoComecouDor(
              controller: viewModel.quandoComecouADorController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoComecouADor',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaFezesVomitoComSangue(
              value: viewModel.obterRespostaEspecifica('fezesOuVomitoComSangue'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'fezesOuVomitoComSangue',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaGestante(
              value: viewModel.obterRespostaEspecifica('estaGestante',),
              onChanged: viewModel.alterarEstaGestante,
            ),
            if (viewModel.mostrarTempoDeGravidez) ...[
              const SizedBox(width: columnGap),
              PerguntaQualTempoGravidez(
                controller: viewModel.tempoDeGravidezController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'tempoDeGravidez',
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