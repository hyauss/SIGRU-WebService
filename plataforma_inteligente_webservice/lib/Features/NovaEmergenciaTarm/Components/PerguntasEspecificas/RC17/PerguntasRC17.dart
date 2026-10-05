import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaJaSentiuAntes.dart';
import '../Components/PerguntaTeveAbaloEmocional.dart';
import '../Components/PerguntaEstaComFebre.dart';

import '../Components/PerguntaEstaComDorCorpo.dart';
import '../Components/PerguntaEstaComVomitos.dart';

class PerguntasRC17 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC17({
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
            PerguntaJaSentiuAntes(
              value: viewModel.obterRespostaEspecifica('jaSentiuIssoAntes'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'jaSentiuIssoAntes',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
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

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaComDorCorpo(
              value: viewModel.obterRespostaEspecifica('estaComDorNoCorpo'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaComDorNoCorpo',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEstaComVomitos(
              value: viewModel.obterRespostaEspecifica('estaComVomito'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaComVomito',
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