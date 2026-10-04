import 'package:flutter/material.dart';

import '../Components/PerguntaSangramentoTemCoagulos.dart';
import '../Components/PerguntaSangramentoUltrapassaRoupas.dart';

import '../Components/PerguntaTemDorAbdominal.dart';
import '../Components/PerguntaComoEEssaDor.dart';
import '../Components/PerguntaEstaGestante.dart';
import '../Components/PerguntaQualTempoGravidez.dart';

class PerguntasRO1 extends StatelessWidget {
  const PerguntasRO1({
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
            PerguntaSangramentoTemCoagulos(),
            const SizedBox(width: columnGap),
            PerguntaSangramentoUltrapassaRoupas(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemDorAbdominal(),
            const SizedBox(width: columnGap),
            PerguntaComoEEssaDor(),
            const SizedBox(width: columnGap),
            PerguntaEstaGestante(),
            const SizedBox(width: columnGap),
            PerguntaQualTempoGravidez(),
          ],
        ),
      ],
    );
  }
}