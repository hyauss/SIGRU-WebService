import 'package:flutter/material.dart';

import '../Components/PerguntaAlergicoAQue.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaComoEstaLinguaERosto.dart';
import '../Components/PerguntaBarulhoRespirar.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';

class PerguntasRC2 extends StatelessWidget {
  const PerguntasRC2({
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
            PerguntaAlergicoAQue(),
            const SizedBox(width: columnGap),
            PerguntaTeveAlgumDesmaio(),
            const SizedBox(width: columnGap),
            PerguntaBarulhoRespirar(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaComoEstaLinguaERosto(),
            const SizedBox(width: columnGap),
            PerguntaFazAlgumTratamento(),
          ],
        ),
      ],
    );
  }
}