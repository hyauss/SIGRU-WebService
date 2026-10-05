import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaCorDoSangue.dart';
import '../Components/PerguntaQuandoIniciouSangramento.dart';
import '../Components/PerguntaQuantosEpisodios.dart';

import '../Components/PerguntaJaTeveSangramentosAnteriores.dart';
import '../Components/PerguntaTemCostumeBeber.dart';
import '../Components/PerguntaFezesVomitoComSangue.dart';
import '../Components/PerguntaQuantidadeEncharcaToalha.dart';

class PerguntasRC18 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasRC18({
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
            PerguntaCorDoSangue(
              controller: viewModel.corDoSangueController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'corDoSangue',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQuandoIniciouSangramento(
              controller: viewModel.quandoIniciouSangramentoController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quandoIniciouSangramento',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQuantosEpisodios(
              controller: viewModel.quantosEpisodiosController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantosEpisodios',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaJaTeveSangramentosAnteriores(
              controller: viewModel.teveSangramentosAnterioresController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'teveSangramentosAnteriores',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaTemCostumeBeber(
              controller: viewModel.temCostumeDeBeberController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'temCostumeDeBeber',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaFezesVomitoComSangue(
              value: viewModel.obterRespostaEspecifica('fezesOuVomitoComSangue',),
              onChanged: viewModel.alterarFezesOuVomitoComSangue,
            ),
            if (viewModel.mostrarQuantidadeEncharcaUmaToalha) ...[
              const SizedBox(width: columnGap),
              PerguntaQuantidadeEncharcaToalha(
                controller: viewModel.quantidadeEncharcaUmaToalhaController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'quantidadeEncharcaUmaToalha',
                    valor,
                  );
                },
              ),
            ]
          ],
        ),
      ],
    );
  }
}