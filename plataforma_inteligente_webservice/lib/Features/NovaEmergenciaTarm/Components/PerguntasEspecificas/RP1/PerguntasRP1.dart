import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecouFaltaAr.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

class PerguntasRP1 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRP1({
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
            PerguntaQuandoComecouFaltaAr(
              controller: viewModel.quandoComecouFaltaDeArController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoComecouFaltaDeAr',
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
      ],
    );
  }
}