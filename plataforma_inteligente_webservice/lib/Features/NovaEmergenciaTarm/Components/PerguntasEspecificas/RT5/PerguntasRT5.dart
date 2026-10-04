import 'package:flutter/material.dart';

import '../Components/PerguntaQualSubstanciaQuantidade.dart';
import '../Components/PerguntaHaQuantoTempoIngeriu.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaConvulsionou.dart';

import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaTemDoencaMental.dart';
import '../Components/PerguntaQualDoenca.dart';

class PerguntasRT5 extends StatelessWidget {
  const PerguntasRT5({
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
            PerguntaQualSubstanciaQuantidade(),
            const SizedBox(width: columnGap),
            PerguntaHaQuantoTempoIngeriu(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaOrientadoConfuso(),
            const SizedBox(width: columnGap),
            PerguntaTemDoencaMental(),
            const SizedBox(width: columnGap),
            PerguntaQualDoenca(),
          ],
        ),
      ],
    );
  }
}