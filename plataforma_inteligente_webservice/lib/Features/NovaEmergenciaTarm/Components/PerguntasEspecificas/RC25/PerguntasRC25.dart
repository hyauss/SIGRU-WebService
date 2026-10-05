import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecou.dart';
import '../Components/PerguntaComoEstaEnxergando.dart';
import '../Components/PerguntaHouveTraumaOlho.dart';

class PerguntasRC25 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;
  
  const PerguntasRC25({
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
            PerguntaQuandoComecou(
              controller: viewModel.quandoComecouController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoComecou',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaComoEstaEnxergando(
              controller: viewModel.comoEstaEnxergandoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoEstaEnxergando',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaHouveTraumaOlho(
              value: viewModel.obterRespostaEspecifica('houveTraumaNoOlho'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'houveTraumaNoOlho',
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