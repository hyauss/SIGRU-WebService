import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaMergulhoComCabeca.dart';
import '../Components/PerguntaHouveTrauma.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaEspumaNaBoca.dart';
import '../Components/PerguntaEspumaNoNariz.dart';

class PerguntasRT1 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT1({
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
            PerguntaMergulhoComCabeca(
              controller: viewModel.mergulhouDeCabecaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'mergulhouDeCabeca',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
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
            PerguntaPerdeuSentidos(
              controller: viewModel.perdeuOsSentidosController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'perdeuOsSentidos',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEspumaNaBoca(
              value: viewModel.obterRespostaEspecifica('espumaNaBoca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'espumaNaBoca',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEspumaNoNariz(
              value: viewModel.obterRespostaEspecifica('espumaNoNariz'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'espumaNoNariz',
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