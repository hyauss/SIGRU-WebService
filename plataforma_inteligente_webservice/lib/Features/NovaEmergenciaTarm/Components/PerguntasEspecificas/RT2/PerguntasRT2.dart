import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaTraumaNaCabeca.dart';

import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT2 extends StatelessWidget {
  const PerguntasRT2({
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
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaTraumaNaCabeca(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaDeformidadeBracoPerna(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}