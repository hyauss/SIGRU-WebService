import 'package:flutter/material.dart';

import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaBocaTorta.dart';
import '../Components/PerguntaLadoCorpoDormente.dart';
import '../Components/PerguntaJaTeveAvc.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';

class PerguntasRC1 extends StatelessWidget {
  const PerguntasRC1({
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
            PerguntaTeveAlgumDesmaio(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
            const SizedBox(width: columnGap),
            PerguntaBocaTorta(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaLadoCorpoDormente(),
            const SizedBox(width: columnGap),
            PerguntaJaTeveAvc(),
            const SizedBox(width: columnGap),
            PerguntaFazAlgumTratamento(),
          ],
        ),
      ],
    );
  }
}