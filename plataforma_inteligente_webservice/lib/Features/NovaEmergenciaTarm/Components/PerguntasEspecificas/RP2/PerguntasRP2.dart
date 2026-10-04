import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaFezesVomitoComSangue.dart';
import '../Components/PerguntaEstaComFebre.dart';

class PerguntasRP2 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRP2({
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
            const SizedBox(width: columnGap),
            PerguntaEstaComFebre(
              value: viewModel.obterRespostaEspecifica('estaComFebre'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaComFebre',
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