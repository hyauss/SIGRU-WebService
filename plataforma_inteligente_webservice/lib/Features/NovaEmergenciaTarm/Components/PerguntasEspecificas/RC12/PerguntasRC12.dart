import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouFaltaAr.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaTeveAbaloEmocional.dart';
import '../Components/PerguntaUsouAlcool.dart';

import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC12 extends StatelessWidget {
  const PerguntasRC12({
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
            PerguntaQuandoComecouFaltaAr(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaTeveAbaloEmocional(),
            const SizedBox(width: columnGap),
            PerguntaUsouAlcool(),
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