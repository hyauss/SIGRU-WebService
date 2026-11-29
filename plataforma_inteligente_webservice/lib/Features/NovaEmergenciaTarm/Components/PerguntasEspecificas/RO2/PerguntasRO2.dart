import 'package:flutter/material.dart';

import '../../../NovaEmergenciaTarmViewModel.dart';

import '../Components/PerguntaQuantasGestacoesAnteriores.dart';
import '../Components/PerguntaQuantosPartosAnteriores.dart';
import '../Components/PerguntaQuantosAbortosAnteriores.dart';
import '../Components/PerguntaQualTempoGravidez.dart';

import '../Components/PerguntaEstaAparecendoParteBebe.dart';
import '../Components/PerguntaQuantasCesareasPrevias.dart';
import '../Components/PerguntaEstaComContracao.dart';
import '../Components/PerguntaQuantasContracoesMin.dart';

class PerguntasRO2 extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;
  
  const PerguntasRO2({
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
            PerguntaQuantasGestacoesAnteriores(
              controller: viewModel.quantasGestacoesAnterioresController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantasGestacoesAnteriores',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQuantosPartosAnteriores(
              controller: viewModel.quantosPartosAnterioresController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantosPartosAnteriores',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQuantosAbortosAnteriores(
              controller: viewModel.quantosAbortosAnterioresController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantosAbortosAnteriores',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQualTempoGravidez(
              controller: viewModel.tempoDeGravidezController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'tempoDeGravidez',
                  valor,
                );
              },
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaAparecendoParteBebe(
              controller: viewModel.estaAparecendoParteDoBebeController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'estaAparecendoParteDoBebe',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaQuantasCesareasPrevias(
              controller: viewModel.quantasCesareasPreviasController,
              onChanged: (valor) {
                viewModel.alterarRespostaEspecifica(
                  'quantasCesareasPrevias',
                  valor,
                );
              },
            ),
            const SizedBox(width: columnGap),
            PerguntaEstaComContracao(
              value: viewModel.obterRespostaEspecifica('estaComContracao',),
              onChanged: viewModel.alterarEstaComContracao,
            ),
            if (viewModel.mostrarQuantasContracoes10Min) ...[
              const SizedBox(width: columnGap),
              PerguntaQuantasContracoesMin(
                controller: viewModel.quantasContracoes10MinController,
                onChanged: (valor) {
                  viewModel.alterarRespostaEspecifica(
                    'quantasContracoes10Min',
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