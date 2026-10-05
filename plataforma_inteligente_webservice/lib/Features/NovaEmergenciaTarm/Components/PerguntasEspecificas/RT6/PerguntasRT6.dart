import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoFoiQueda.dart';
import '../Components/PerguntaDeQueAltura.dart';
import '../Components/PerguntaEstaEmViaPublica.dart';

import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaBateuACabeca.dart';
import '../Components/PerguntaApresentouConvulsaoPosQueda.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaConsegueDeambular.dart';
import '../Components/PerguntaUsouAlcool.dart';

class PerguntasRT6 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT6({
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
            PerguntaQuandoFoiQueda(
              controller: viewModel.quandoFoiAQuedaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoFoiAQueda',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaDeQueAltura(
              controller: viewModel.deQueAlturaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'deQueAltura',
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
            PerguntaBateuACabeca(
              value: viewModel.obterRespostaEspecifica('bateuACabeca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'bateuACabeca',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaApresentouConvulsaoPosQueda(
              value: viewModel.obterRespostaEspecifica('apresentouConvulsaoPosQueda'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'apresentouConvulsaoPosQueda',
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

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            PerguntaConsegueDeambular(
              controller: viewModel.consegueDeambularController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'consegueDeambular',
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
          ],
        ),
      ],
    );
  }
}