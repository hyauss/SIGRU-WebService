import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuantasVezes.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaUrinouHoje.dart';
import '../Components/PerguntaConsegueAndar.dart';

import '../Components/PerguntaFezesVomitoComSangue.dart';
import '../Components/PerguntaSenteAlgumaDor.dart';
import '../Components/PerguntaQueDorEstaSentindo.dart';

class PerguntasRC11 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC11({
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
            PerguntaQuantasVezes(
              controller: viewModel.quantasVezesController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantasVezes',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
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
            PerguntaUrinouHoje(
              value: viewModel.obterRespostaEspecifica('urinouHoje'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'urinouHoje',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaConsegueAndar(
              value: viewModel.obterRespostaEspecifica('consegueAndar'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'consegueAndar',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            PerguntaSenteAlgumaDor(
              value: viewModel.obterRespostaEspecifica('senteAlgumaDor',),
              onChanged: viewModel.alterarSenteAlgumaDor,
            ),
            if (viewModel.mostrarQueDorEstaSentindoRC11) ...[
              const SizedBox(width: columnGap),
              PerguntaQueDorEstaSentindo(
                controller: viewModel.queDorEstaSentindoController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'queDorEstaSentindo',
                    valor,
                  );
                },
              ),
            ],
          ],
        ),
      ],
    );
  }
}