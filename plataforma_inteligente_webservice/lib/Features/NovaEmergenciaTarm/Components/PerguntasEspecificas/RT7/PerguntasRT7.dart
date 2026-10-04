import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaQueimaduraOnde.dart';
import '../Components/PerguntaFormouBolhas.dart';

import '../Components/PerguntaFoiQueimadoPeloQue.dart';
import '../Components/PerguntaHouveQueda.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaEstavaAmbienteFechadoInalouFumaca.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT7 extends StatelessWidget {
  const PerguntasRT7({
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
            PerguntaQueimaduraOnde(),
            const SizedBox(width: columnGap),
            PerguntaFormouBolhas(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaFoiQueimadoPeloQue(),
            const SizedBox(width: columnGap),
            PerguntaHouveQueda(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstavaAmbienteFechadoInalouFumaca(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}