import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoFoiQueda.dart';
import '../Components/PerguntaDeQueAltura.dart';
import '../Components/PerguntaEstaEmViaPublica.dart';

import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaBateuACabeca.dart';
import '../Components/PerguntaApresentouConvulsaoPosQueda.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaConsegueDeambular.dart';
import '../Components/PerguntaUsouAlcool.dart';

class PerguntasRT6 extends StatelessWidget {
  const PerguntasRT6({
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
            PerguntaQuandoFoiQueda(),
            const SizedBox(width: columnGap),
            PerguntaDeQueAltura(),
            const SizedBox(width: columnGap),
            PerguntaEstaEmViaPublica(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaBateuACabeca(),
            const SizedBox(width: columnGap),
            PerguntaApresentouConvulsaoPosQueda(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaDeformidadeBracoPerna(),
            const SizedBox(width: columnGap),
            PerguntaConsegueDeambular(),
            const SizedBox(width: columnGap),
            PerguntaUsouAlcool(),
          ],
        ),
      ],
    );
  }
}