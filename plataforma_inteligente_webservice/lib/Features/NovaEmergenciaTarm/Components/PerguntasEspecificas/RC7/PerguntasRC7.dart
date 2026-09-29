import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaEpileptico.dart';
import '../Components/PerguntaEstaTomandoOsRemedios.dart';

import '../Components/PerguntaTeveQuantasVezes.dart';
import '../Components/PerguntaConsegueMovimentarPescoco.dart';
import '../Components/PerguntaBateuACabeca.dart';
import '../Components/PerguntaBateuAntesDepoisConvulsao.dart';

import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';

class PerguntasRC7 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC7({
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
            PerguntaEpileptico(
              value: viewModel.obterRespostaEspecifica('epileptico',),
              onChanged: viewModel.alterarEEpileptico,
            ),
            if (viewModel.mostrarEstaTomandoOsRemediosRC7) ...[
              const SizedBox(width: columnGap),
              PerguntaEstaTomandoOsRemedios(
                value: viewModel.obterRespostaEspecifica('estaTomandoOsRemedios'),
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'estaTomandoOsRemedios',
                    valor,
                  );
                },
              ),
            ],
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTeveQuantasVezes(
              controller: viewModel.teveQuantasVezesController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'teveQuantasVezes',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaConsegueMovimentarPescoco(
              value: viewModel.obterRespostaEspecifica('consegueMovimentarPescoco'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'consegueMovimentarPescoco',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaBateuACabeca(
              value: viewModel.obterRespostaEspecifica('bateuACabeca',),
              onChanged: viewModel.alterarBateuACabeca,
            ),
            if (viewModel.mostrarBateuAntesOuDepoisDaConvulsaoRC7) ...[
              const SizedBox(width: columnGap),
              PerguntaBateuAntesDepoisConvulsao(
                value: viewModel.obterRespostaEspecifica('bateuAntesOuDepoisDaConvulsao'),
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'bateuAntesOuDepoisDaConvulsao',
                    valor,
                  );
                },
              ),
            ],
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
          ],
        ),
      ],
    );
  }
}