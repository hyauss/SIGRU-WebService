import 'package:flutter/material.dart';

import '../Components/PerguntaQuantasGestacoesAnteriores.dart';
import '../Components/PerguntaQuantosPartosAnteriores.dart';
import '../Components/PerguntaQuantosAbortosAnteriores.dart';
import '../Components/PerguntaQualTempoGravidez.dart';

import '../Components/PerguntaEstaAparecendoParteBebe.dart';
import '../Components/PerguntaQuantasCesareasPrevias.dart';
import '../Components/PerguntaEstaComContracao.dart';
import '../Components/PerguntaQuantasContracoesMin.dart';

class PerguntasRO2 extends StatelessWidget {
  const PerguntasRO2({
    super.key,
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
            PerguntaQuantasGestacoesAnteriores(),
            const SizedBox(width: columnGap),
            PerguntaQuantosPartosAnteriores(),
            const SizedBox(width: columnGap),
            PerguntaQuantosAbortosAnteriores(),
            const SizedBox(width: columnGap),
            PerguntaQualTempoGravidez(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaAparecendoParteBebe(),
            const SizedBox(width: columnGap),
            PerguntaQuantasCesareasPrevias(),
            const SizedBox(width: columnGap),
            PerguntaEstaComContracao(),
            const SizedBox(width: columnGap),
            PerguntaQuantasContracoesMin(),
          ],
        ),
      ],
    );
  }
}