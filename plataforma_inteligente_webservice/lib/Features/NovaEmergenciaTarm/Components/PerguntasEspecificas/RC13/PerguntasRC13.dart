import 'package:flutter/material.dart';

import '../Components/PerguntaHouveTrauma.dart';
import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaFezesVomitoComSangue.dart';

import '../Components/PerguntaEstaGestante.dart';
import '../Components/PerguntaQualTempoGravidez.dart';

class PerguntasRC13 extends StatelessWidget {
  const PerguntasRC13({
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
            PerguntaHouveTrauma(),
            const SizedBox(width: columnGap),
            PerguntaQuandoComecouDor(),
            const SizedBox(width: columnGap),
            PerguntaFezesVomitoComSangue(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaGestante(),
            const SizedBox(width: columnGap),
            PerguntaQualTempoGravidez(),
          ],
        ),
      ],
    );
  }
}