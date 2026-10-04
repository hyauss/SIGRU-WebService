import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaCorPeleTesticulos.dart';
import '../Components/PerguntaTemColica.dart';

class PerguntasRC16 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC16({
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
            PerguntaCorPeleTesticulos(
              controller: viewModel.corDaPeleDosTesticulosController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'corDaPeleDosTesticulos',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaTemColica(
              value: viewModel.obterRespostaEspecifica('temColica'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'temColica',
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