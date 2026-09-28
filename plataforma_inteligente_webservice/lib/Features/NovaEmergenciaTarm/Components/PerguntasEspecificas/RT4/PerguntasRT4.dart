import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaEmQualParteCorpo.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT4 extends StatelessWidget {
  const PerguntasRT4({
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
            PerguntaQuandoFoiEpisodio(),
            const SizedBox(width: columnGap),
            PerguntaEmQualParteCorpo(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaConvulsionou(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}