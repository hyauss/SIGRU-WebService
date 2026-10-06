import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaHaFogoFumaca.dart';
import '../Components/PerguntaRedeEletricaAfetada.dart';
import '../Components/PerguntaHaRiscoDesabamento.dart';
import '../Components/PerguntaHaVazamentoAlgumaCoisa.dart';

class PerguntasRT3 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRT3({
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
            PerguntaHaFogoFumaca(
              controller: viewModel.haFogoOuFumacaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'haFogoOuFumaca',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaRedeEletricaAfetada(
              controller: viewModel.redeEletricaEstaAfetadaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'redeEletricaEstaAfetada',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaHaRiscoDesabamento(
              controller: viewModel.haRiscoDeDesabamentoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'haRiscoDeDesabamento',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaHaVazamentoAlgumaCoisa(
              controller: viewModel.haVazamentoDeAlgumaCoisaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'haVazamentoDeAlgumaCoisa',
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