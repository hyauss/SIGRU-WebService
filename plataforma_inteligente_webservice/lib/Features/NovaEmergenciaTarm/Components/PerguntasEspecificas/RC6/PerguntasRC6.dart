import 'package:flutter/material.dart';

import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaJaTeveADorAntes.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaSentindoMaisAlgumaCoisa.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';
import '../Components/PerguntaHouveTrauma.dart';

class PerguntasRC6 extends StatelessWidget {
  const PerguntasRC6({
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
            PerguntaQuantoTempoFaz(),
            const SizedBox(width: columnGap),
            PerguntaJaTeveADorAntes(),
            const SizedBox(width: columnGap),
            PerguntaTeveAlgumDesmaio(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaSentindoMaisAlgumaCoisa(),
            const SizedBox(width: columnGap),
            PerguntaFazAlgumTratamento(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaHouveTrauma(),
          ],
        ),
      ],
    );
  }
}