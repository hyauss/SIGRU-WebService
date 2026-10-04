import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaEstaEmViaPublica.dart';
import '../Components/PerguntaEstavaDeCapaceteCinto.dart';

import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaBateuACabeca.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT8 extends StatelessWidget {
  const PerguntasRT8({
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
            PerguntaEstaEmViaPublica(),
            const SizedBox(width: columnGap),
            PerguntaEstavaDeCapaceteCinto(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaDeformidadeBracoPerna(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaBateuACabeca(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}