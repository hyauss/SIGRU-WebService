import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecou.dart';

class PerguntasRC23 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC23({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaQuandoComecou(
              controller: viewModel.quandoComecouController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoComecou',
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