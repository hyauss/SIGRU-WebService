import 'package:flutter/material.dart';

import '../Components/PerguntaComoOcorreu.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaBarulhoRespirar.dart';

import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC8 extends StatelessWidget {
  const PerguntasRC8({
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
            PerguntaComoOcorreu(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaBarulhoRespirar(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}