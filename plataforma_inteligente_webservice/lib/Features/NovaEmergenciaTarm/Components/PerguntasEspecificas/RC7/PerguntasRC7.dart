import 'package:flutter/material.dart';

import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaEpileptico.dart';
import '../Components/PerguntaEstaTomandoOsRemedios.dart';

import '../Components/PerguntaTeveQuantasVezes.dart';
import '../Components/PerguntaConsegueMovimentarPescoco.dart';
import '../Components/PerguntaBateuACabeca.dart';
import '../Components/PerguntaBateuAntesDepoisConvulsao.dart';

import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';

class PerguntasRC7 extends StatelessWidget {
  const PerguntasRC7({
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
            PerguntaQuantoTempoFaz(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
            const SizedBox(width: columnGap),
            PerguntaEpileptico(),
            const SizedBox(width: columnGap),
            PerguntaEstaTomandoOsRemedios(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTeveQuantasVezes(),
            const SizedBox(width: columnGap),
            PerguntaConsegueMovimentarPescoco(),
            const SizedBox(width: columnGap),
            PerguntaBateuACabeca(),
            const SizedBox(width: columnGap),
            PerguntaBateuAntesDepoisConvulsao(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaUsouDrogas(),
          ],
        ),
      ],
    );
  }
}