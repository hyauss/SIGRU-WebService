import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaSangramentoTemCoagulos.dart';
import '../Components/PerguntaSangramentoUltrapassaRoupas.dart';

import '../Components/PerguntaTemDorAbdominal.dart';
import '../Components/PerguntaComoEEssaDor.dart';
import '../Components/PerguntaEstaGestante.dart';
import '../Components/PerguntaQualTempoGravidez.dart';

class PerguntasRO1 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRO1({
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
            PerguntaSangramentoTemCoagulos(
              controller: viewModel.sangramentoTemCoagulosController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'sangramentoTemCoagulos',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaSangramentoUltrapassaRoupas(
              controller: viewModel.sangramentoUltrapassaRoupasController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'sangramentoUltrapassaRoupas',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemDorAbdominal(
              value: viewModel.obterRespostaEspecifica('temDorAbdominal',),
              onChanged: viewModel.alterarTemDorAbdominal,
            ),
            if (viewModel.mostrarComoEEssaDor) ...[
              const SizedBox(width: columnGap),
              PerguntaComoEEssaDor(
                controller: viewModel.comoEEssaDorController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'comoEEssaDor',
                    valor,
                  );
                },
              ),
            ],
            const SizedBox(width: columnGap),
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