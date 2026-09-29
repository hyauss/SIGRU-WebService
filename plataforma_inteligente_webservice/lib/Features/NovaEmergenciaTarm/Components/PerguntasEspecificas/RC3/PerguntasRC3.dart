import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaCostumaSentirFaltaAr.dart';
import '../Components/PerguntaUsoMedicacaoFaltaAr.dart';
import '../Components/PerguntaHouveMelhoraRemedio.dart';

import '../Components/PerguntaFazAlgumTratamento.dart';

class PerguntasRC3 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC3({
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
            PerguntaTeveAlgumDesmaio(
              controller: viewModel.teveAlgumDesmaioController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'teveAlgumDesmaio',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaCostumaSentirFaltaAr(
              value: viewModel.obterRespostaEspecifica('costumaSentirFaltaDeAr'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'costumaSentirFaltaDeAr',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaUsoMedicacaoFaltaAr(
              value: viewModel.obterRespostaEspecifica('jaFezUsoMedicacaoFaltaDeAr',),
              onChanged: viewModel.alterarUsoMedicacaoFaltaDeAr,
            ),
            if (viewModel.mostrarHouveMelhoraRemedioRC3) ...[
              const SizedBox(width: columnGap),
              PerguntaHouveMelhoraRemedio(
                controller: viewModel.houveMelhoraRemedioController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'houveMelhoraComRemedio',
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
            PerguntaFazAlgumTratamento(
              controller: viewModel.fazAlgumTratamentoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'fazAlgumTratamento',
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