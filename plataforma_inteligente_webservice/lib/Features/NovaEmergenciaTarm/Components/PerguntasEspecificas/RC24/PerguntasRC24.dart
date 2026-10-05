import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuandoComecou.dart';
import '../Components/PerguntaEstavaDeCapaceteCinto.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaTemAlgumaDeformidade.dart';
import '../Components/PerguntaTemAlgumFerimento.dart';
import '../Components/PerguntaOssoAparecendo.dart';

class PerguntasRC24 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC24({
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
            PerguntaEstavaDeCapaceteCinto(
              controller: viewModel.estavaDeCapaceteOuCintoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estavaDeCapaceteOuCinto',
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

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemAlgumaDeformidade(
              controller: viewModel.temAlgumaDeformidadeController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'temAlgumaDeformidade',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaTemAlgumFerimento(
              controller: viewModel.temAlgumFerimentoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'temAlgumFerimento',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaOssoAparecendo(
              controller: viewModel.ossoAparecendoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'ossoAparecendo',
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