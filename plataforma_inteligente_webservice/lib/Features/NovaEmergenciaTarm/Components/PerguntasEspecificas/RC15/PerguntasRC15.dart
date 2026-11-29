import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaComoEstaUrina.dart';
import '../Components/PerguntaDorDeBarriga.dart';
import '../Components/PerguntaHouveTraumaLocal.dart';

import '../Components/PerguntaComoEstaMovESensBracos.dart';
import '../Components/PerguntaComoEstaMovESensPernas.dart';

class PerguntasRC15 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC15({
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
            PerguntaComoEstaUrina(
              controller: viewModel.comoEstaUrinaController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoEstaUrina',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaDorDeBarriga(
              value: viewModel.obterRespostaEspecifica('dorDeBarriga'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'dorDeBarriga',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaHouveTraumaLocal(
              value: viewModel.obterRespostaEspecifica('houveTraumaLocal'),
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'houveTraumaLocal',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaComoEstaMovESensBracos(
              controller: viewModel.comoEstaMovimentoESensibilidadeBracosController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoEstaMovimentoESensibilidadeBracos',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaComoEstaMovESensPernas(
              controller: viewModel.comoEstaMovimentoESensibilidadePernasController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'comoEstaMovimentoESensibilidadePernas',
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