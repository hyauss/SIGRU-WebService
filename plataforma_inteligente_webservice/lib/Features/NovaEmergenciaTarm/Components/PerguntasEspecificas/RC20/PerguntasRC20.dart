import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaTeveAbaloEmocional.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaConvulsionou.dart';

class PerguntasRC20 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC20({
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
            PerguntaTeveAbaloEmocional(
              value: viewModel.obterRespostaEspecifica('teveAbaloEmocional'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'teveAbaloEmocional',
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
      ],
    );
  }
}