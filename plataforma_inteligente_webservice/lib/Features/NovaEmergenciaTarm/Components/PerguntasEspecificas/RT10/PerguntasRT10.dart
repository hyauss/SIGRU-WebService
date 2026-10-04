import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaDeformidadeTorax.dart';

import '../Components/PerguntaTemViscerasAparecendo.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaConvulsionou.dart';

class PerguntasRT10 extends StatelessWidget {
  const PerguntasRT10({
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
            PerguntaDeformidadeTorax(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemViscerasAparecendo(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
          ],
        ),
      ],
    );
  }
}