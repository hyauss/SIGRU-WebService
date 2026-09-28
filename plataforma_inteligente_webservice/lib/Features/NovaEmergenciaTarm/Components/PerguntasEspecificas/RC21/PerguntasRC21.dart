import 'package:flutter/material.dart';

import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaRostoInchado.dart';
import '../Components/PerguntaLinguaInchada.dart';
import '../Components/PerguntaDorCoceira.dart';

class PerguntasRC21 extends StatelessWidget {
  const PerguntasRC21({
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
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaRostoInchado(),
            const SizedBox(width: columnGap),
            PerguntaLinguaInchada(),
            const SizedBox(width: columnGap),
            PerguntaDorCoceira(),
          ],
        ),
      ],
    );
  }
}