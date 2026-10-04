import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiEpisodio.dart';
import '../Components/PerguntaEstaEmViaPublica.dart';
import '../Components/PerguntaEstavaDeCapaceteCinto.dart';

import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaSangramentoOuvido.dart';
import '../Components/PerguntaConvulsionou.dart';
import '../Components/PerguntaSangramentoNariz.dart';

import '../Components/PerguntaComoEstaoBracosEPernas.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRT9 extends StatelessWidget {
  const PerguntasRT9({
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
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaSangramentoOuvido(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
            const SizedBox(width: columnGap),
            PerguntaSangramentoNariz(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaComoEstaoBracosEPernas(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}