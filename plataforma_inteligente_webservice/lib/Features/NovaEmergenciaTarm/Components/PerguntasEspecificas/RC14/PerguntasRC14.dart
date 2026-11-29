import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaConsegueMexerCabeca.dart';
import '../Components/PerguntaDorDeCabeca.dart';
import '../Components/PerguntaLuzIncomoda.dart';

import '../Components/PerguntaTevePancadaPescoco.dart';
import '../Components/PerguntaManchaVermelhaCorpo.dart';
import '../Components/PerguntaOndeEstaMancha.dart';

class PerguntasRC14 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC14({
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
            PerguntaConsegueMexerCabeca(
              value: viewModel.obterRespostaEspecifica('consegueMexerACabeca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'consegueMexerACabeca',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaDorDeCabeca(
              value: viewModel.obterRespostaEspecifica('dorDeCabeca'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'dorDeCabeca',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaLuzIncomoda(
              value: viewModel.obterRespostaEspecifica('luzIncomoda'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'luzIncomoda',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTevePancadaPescoco(
              value: viewModel.obterRespostaEspecifica('tevePancadaNoPescoco'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'tevePancadaNoPescoco',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaManchaVermelhaCorpo(
              value: viewModel.obterRespostaEspecifica('manchaVermelhaNoCorpo',),
              onChanged: viewModel.alterarManchaVermelhaCorpo,
            ),
            if (viewModel.mostrarOndeEstaAMancha) ...[
              const SizedBox(width: columnGap),
              PerguntaOndeEstaMancha(
                controller: viewModel.ondeEstaAManchaController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'ondeEstaAMancha',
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