import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecou.dart';
import '../Components/PerguntaEstavaDeCapaceteCinto.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaTemAlgumaDeformidade.dart';
import '../Components/PerguntaTemAlgumFerimento.dart';
import '../Components/PerguntaOssoAparecendo.dart';

class PerguntasRC24 extends StatelessWidget {
  const PerguntasRC24({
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
            PerguntaQuandoComecou(),
            const SizedBox(width: columnGap),
            PerguntaEstavaDeCapaceteCinto(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemAlgumaDeformidade(),
            const SizedBox(width: columnGap),
            PerguntaTemAlgumFerimento(),
            const SizedBox(width: columnGap),
            PerguntaOssoAparecendo(),
          ],
        ),
      ],
    );
  }
}